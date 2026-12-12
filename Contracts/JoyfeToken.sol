// SPDX-License-Identifier: MIT
pragma solidity ^0.8.31;

import "@openzeppelin/contracts@5.4.0/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts@5.4.0/access/Ownable.sol";

/// @title JoyfeToken
/// @notice Token ERC-20 del videojuego JoyfeGame.
contract JoyfeToken is ERC20, Ownable {

    // Variables de estado
    address public minter;

    // Errores personalizados
    error UnauthorizedMinter(address caller);
    error InvalidAddress();

    // Eventos
    event MinterChanged(address indexed newMinter);

    // Modificadores
    modifier onlyGame() {
        if (msg.sender != minter) {
            revert UnauthorizedMinter(msg.sender);
        }
        _;
    }

    /// @notice Inicializa el token y su propietario.
    constructor() ERC20("JoyfeToken", "JOY") Ownable(msg.sender) {
    }

    /// @notice Establece la direccion autorizada para emitir JOY.
    /// @param newMinter Nueva direccion autorizada.
    function setMinter(address newMinter) external onlyOwner {
        if (newMinter == address(0)) {
            revert InvalidAddress();
        }

        minter = newMinter;
        emit MinterChanged(newMinter);
    }

    /// @notice Crea nuevos tokens para un jugador.
    /// @param player Direccion que recibe los tokens.
    /// @param amount Cantidad en unidades minimas de JOY.
    function mint(address player, uint256 amount) external onlyGame {
        _mint(player, amount);
    }
}
