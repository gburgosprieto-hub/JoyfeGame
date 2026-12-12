// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import "@openzeppelin/contracts@5.4.0/access/Ownable.sol";

/// @title JoyfeWhitelist
/// @notice Gestiona los permisos de los jugadores de JoyfeGame.
contract JoyfeWhitelist is Ownable {

    // Estados de los jugadores
    enum Status {
        Unregistered,
        Allowed,
        Banned
    }

    // Variables de estado
    mapping(address => Status) private players;
    address public game;

    // Errores personalizados
    error UnauthorizedCaller(address caller);
    error InvalidAddress();
    error PlayerBanned(address player);
    error PlayerNotBanned(address player);

    // Eventos
    event GameChanged(address indexed newGame);
    event PlayerAllowed(address indexed player);
    event PlayerBannedEvent(address indexed player);
    event PlayerUnbanned(address indexed player);

    // Modificadores
    modifier onlyOwnerOrGame() {
        if (msg.sender != owner() && msg.sender != game) {
            revert UnauthorizedCaller(msg.sender);
        }
        _;
    }

    /// @notice Inicializa el propietario del contrato.
    constructor() Ownable(msg.sender) {
    }

    /// @notice Establece la direccion del contrato JoyfeGame.
    /// @param newGame Direccion del contrato autorizado.
    function setGame(address newGame) external onlyOwner {
        if (newGame == address(0)) {
            revert InvalidAddress();
        }

        game = newGame;
        emit GameChanged(newGame);
    }

    /// @notice Permite a un jugador acceder al juego.
    /// @param player Direccion del jugador.
    function allowPlayer(address player) external onlyOwnerOrGame {
        if (player == address(0)) {
            revert InvalidAddress();
        }

        if (players[player] == Status.Banned) {
            revert PlayerBanned(player);
        }

        players[player] = Status.Allowed;

        emit PlayerAllowed(player);
    }

    /// @notice Banea a un jugador.
    /// @param player Direccion del jugador.
    function banPlayer(address player) external onlyOwnerOrGame {
        if (player == address(0)) {
            revert InvalidAddress();
        }

        players[player] = Status.Banned;

        emit PlayerBannedEvent(player);
    }

    /// @notice Elimina el baneo de un jugador.
    /// @param player Direccion del jugador baneado.
    function unbanPlayer(address player) external onlyOwner {
        if (player == address(0)) {
            revert InvalidAddress();
        }

        if (players[player] != Status.Banned) {
            revert PlayerNotBanned(player);
        }

        players[player] = Status.Unregistered;

        emit PlayerUnbanned(player);
    }

    /// @notice Comprueba si un jugador esta permitido.
    /// @param player Direccion del jugador.
    /// @return True si el jugador esta permitido.
    function isAllowed(address player) external view returns (bool) {
        return players[player] == Status.Allowed;
    }

    /// @notice Comprueba si un jugador esta baneado.
    /// @param player Direccion del jugador.
    /// @return True si el jugador esta baneado.
    function isBanned(address player) external view returns (bool) {
        return players[player] == Status.Banned;
    }
}
