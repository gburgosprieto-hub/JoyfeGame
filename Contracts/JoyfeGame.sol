// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import "@openzeppelin/contracts@5.4.0/access/Ownable.sol";
import "@openzeppelin/contracts@5.4.0/utils/ReentrancyGuard.sol";
import "./JoyfeToken.sol";
import "./JoyfeWhitelist.sol";

/// @title JoyfeGame
/// @notice Contrato principal del videojuego JoyfeGame.
contract JoyfeGame is Ownable, ReentrancyGuard {

    // Estructuras
    struct Player {
        string nick;
        uint256 registeredAt;
        uint256 itemsPurchased;
        bool registered;
        uint256 level;
    }

    struct Item {
        string name;
        uint256 price;
        uint256 stock;
        bool active;
    }

    // Variables de estado
    JoyfeToken public immutable token;
    JoyfeWhitelist public immutable whitelist;

    uint256 public immutable withdrawalThreshold;
    uint256 public constant EXCHANGE_RATE = 1000;
    uint256 public constant LEVEL_UP_COST = 0.05 ether;

    mapping(address => Player) private players;

    Item[] private items;

    mapping(address => uint256[]) private inventories;

    // Errores personalizados
    error InvalidAddress();
    error InvalidThreshold();
    error PlayerNotAllowed(address player);
    error PlayerBanned(address player);
    error PlayerAlreadyRegistered(address player);
    error PlayerNotRegistered(address player);
    error InvalidNick();
    error InvalidEthAmount();

    error InvalidItemName();
    error InvalidItemPrice();
    error InvalidItemStock();
    error InvalidItemId(uint256 itemId);

    error ItemNotActive(uint256 itemId);
    error ItemOutOfStock(uint256 itemId);
    error TokenTransferFailed();

    error WithdrawalFailed();
    error OwnershipRenounceDisabled();

    // Eventos
    event PlayerAllowed(address indexed player);
    event PlayerBannedEvent(address indexed player);

    event PlayerRegistered(
        address indexed player,
        string nick,
        uint256 registeredAt
    );

    event EthSwapped(
        address indexed player,
        uint256 ethAmount,
        uint256 joyAmount
    );

    event ItemCreated(
        uint256 indexed itemId,
        string name,
        uint256 price,
        uint256 stock
    );

    event ItemStatusChanged(
        uint256 indexed itemId,
        bool active
    );

    event ItemPurchased(
        address indexed player,
        uint256 indexed itemId,
        uint256 price
    );

    event FundsWithdrawn(
        address indexed recipient,
        uint256 amount
    );

    event LevelUp(
        address indexed player,
        uint256 newLevel,
        uint256 cost
    );

    // Modificadores
    modifier onlyRegisteredPlayer() {
        if (whitelist.isBanned(msg.sender)) {
            revert PlayerBanned(msg.sender);
        }

        if (!whitelist.isAllowed(msg.sender)) {
            revert PlayerNotAllowed(msg.sender);
        }

        if (!players[msg.sender].registered) {
            revert PlayerNotRegistered(msg.sender);
        }

        _;
    }

    modifier validItem(uint256 itemId) {
        if (itemId >= items.length) {
            revert InvalidItemId(itemId);
        }

        _;
    }

    /// @notice Inicializa el juego y conecta sus contratos.
    /// @param tokenAddress Direccion de JoyfeToken.
    /// @param whitelistAddress Direccion de JoyfeWhitelist.
    /// @param threshold Umbral de retirada de ETH en wei.
    constructor(
        address tokenAddress,
        address whitelistAddress,
        uint256 threshold
    ) Ownable(msg.sender) {

        if (
            tokenAddress == address(0) ||
            whitelistAddress == address(0) ||
            tokenAddress.code.length == 0 ||
            whitelistAddress.code.length == 0
        ) {
            revert InvalidAddress();
        }

        if (threshold == 0) {
            revert InvalidThreshold();
        }

        token = JoyfeToken(tokenAddress);
        whitelist = JoyfeWhitelist(whitelistAddress);
        withdrawalThreshold = threshold;
    }

    /// @notice Impide que el contrato se quede sin propietario.
    function renounceOwnership() public pure override {
        revert OwnershipRenounceDisabled();
    }

    /// @notice Autoriza a un jugador desde JoyfeGame.
    /// @param player Direccion del jugador.
    function allowPlayer(address player) external onlyOwner {
        whitelist.allowPlayer(player);

        emit PlayerAllowed(player);
    }

    /// @notice Banea a un jugador desde JoyfeGame.
    /// @param player Direccion del jugador.
    function banPlayer(address player) external onlyOwner {
        whitelist.banPlayer(player);

        emit PlayerBannedEvent(player);
    }

    /// @notice Registra al jugador que realiza la llamada.
    /// @param nick Alias del jugador.
    function registerPlayer(string calldata nick) external {

        if (whitelist.isBanned(msg.sender)) {
            revert PlayerBanned(msg.sender);
        }

        if (!whitelist.isAllowed(msg.sender)) {
            revert PlayerNotAllowed(msg.sender);
        }

        if (players[msg.sender].registered) {
            revert PlayerAlreadyRegistered(msg.sender);
        }

        if (bytes(nick).length == 0) {
            revert InvalidNick();
        }

        players[msg.sender] = Player({
            nick: nick,
            registeredAt: block.timestamp,
            itemsPurchased: 0,
            registered: true,
            level: 1
        });

        emit PlayerRegistered(
            msg.sender,
            nick,
            block.timestamp
        );
    }

    /// @notice Intercambia ETH por tokens JOY.
    /// @dev Comprueba automaticamente el umbral de retirada.
    function swapEthForJoy()
        external
        payable
        nonReentrant
        onlyRegisteredPlayer
    {
        if (msg.value == 0) {
            revert InvalidEthAmount();
        }

        uint256 joyAmount = msg.value * EXCHANGE_RATE;

        token.mint(msg.sender, joyAmount);

        emit EthSwapped(
            msg.sender,
            msg.value,
            joyAmount
        );

        _checkWithdrawal();
    }

    /// @notice Crea un objeto en el catalogo del juego.
    /// @param name Nombre del objeto.
    /// @param price Precio en unidades minimas de JOY.
    /// @param stock Cantidad inicial disponible.
    function createItem(
        string calldata name,
        uint256 price,
        uint256 stock
    ) external onlyOwner {

        if (bytes(name).length == 0) {
            revert InvalidItemName();
        }

        if (price == 0) {
            revert InvalidItemPrice();
        }

        if (stock == 0) {
            revert InvalidItemStock();
        }

        uint256 itemId = items.length;

        items.push(Item({
            name: name,
            price: price,
            stock: stock,
            active: true
        }));

        emit ItemCreated(
            itemId,
            name,
            price,
            stock
        );
    }

    /// @notice Activa o desactiva un objeto del catalogo.
    /// @param itemId Identificador del objeto.
    /// @param active Nuevo estado del objeto.
    function setItemActive(
        uint256 itemId,
        bool active
    ) external onlyOwner validItem(itemId) {

        items[itemId].active = active;

        emit ItemStatusChanged(itemId, active);
    }

    /// @notice Compra un objeto pagando con tokens JOY.
    /// @param itemId Identificador del objeto que se compra.
    function buyItem(uint256 itemId)
        external
        nonReentrant
        onlyRegisteredPlayer
        validItem(itemId)
    {
        Item storage item = items[itemId];

        if (!item.active) {
            revert ItemNotActive(itemId);
        }

        if (item.stock == 0) {
            revert ItemOutOfStock(itemId);
        }

        uint256 price = item.price;

        item.stock--;

        inventories[msg.sender].push(itemId);

        players[msg.sender].itemsPurchased++;

        bool success = token.transferFrom(
            msg.sender,
            address(this),
            price
        );

        if (!success) {
            revert TokenTransferFailed();
        }

        emit ItemPurchased(
            msg.sender,
            itemId,
            price
        );
    }

    /// @notice Permite subir de nivel pagando 0.05 JOY.
    function levelUp()
        external
        nonReentrant
        onlyRegisteredPlayer
    {
        players[msg.sender].level++;

        bool success = token.transferFrom(
            msg.sender,
            address(this),
            LEVEL_UP_COST
        );

        if (!success) {
            revert TokenTransferFailed();
        }

        emit LevelUp(
            msg.sender,
            players[msg.sender].level,
            LEVEL_UP_COST
        );
    }

    /// @notice Consulta el perfil de un jugador.
    /// @param player Direccion del jugador.
    /// @return Perfil almacenado del jugador.
    function getPlayer(address player)
        external
        view
        returns (Player memory)
    {
        return players[player];
    }

    /// @notice Consulta el inventario de un jugador.
    /// @param player Direccion del jugador.
    /// @return Identificadores de los objetos comprados.
    function getInventory(address player)
        external
        view
        returns (uint256[] memory)
    {
        return inventories[player];
    }

    /// @notice Consulta el saldo ETH del contrato.
    /// @return Saldo del contrato expresado en wei.
    function getEthBalance()
        external
        view
        returns (uint256)
    {
        return address(this).balance;
    }

    /// @notice Consulta un objeto del catalogo.
    /// @param itemId Identificador del objeto.
    /// @return Datos almacenados del objeto.
    function getItem(uint256 itemId)
        external
        view
        validItem(itemId)
        returns (Item memory)
    {
        return items[itemId];
    }

    /// @notice Consulta cuantos objetos hay en el catalogo.
    /// @return Numero total de objetos.
    function getItemCount()
        external
        view
        returns (uint256)
    {
        return items.length;
    }

    /// @notice Consulta el nivel de un jugador.
    /// @param player Direccion del jugador.
    /// @return Nivel actual del jugador.
    function getLevel(address player)
        external
        view
        returns (uint256)
    {
        return players[player].level;
    }

    /// @dev Envia todo el ETH acumulado al owner
    /// cuando se alcanza o supera el umbral.
    function _checkWithdrawal() private {

        uint256 balance = address(this).balance;

        if (balance >= withdrawalThreshold) {

            address payable recipient = payable(owner());

            (bool success, ) = recipient.call{
                value: balance
            }("");

            if (!success) {
                revert WithdrawalFailed();
            }

            emit FundsWithdrawn(
                recipient,
                balance
            );
        }
    }
}
