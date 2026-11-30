// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title Wrapped ALTRUISTA (wALT) - Contrato Puente Multi-Red Oficial
 * @notice Representacion 1:1 respaldada por activos bloqueados en el Libro Mayor Nativo ALTRUISTA (SHA3-512).
 */
contract WrappedAltruista {
    string public constant name = "Wrapped ALTRUISTA";
    string public constant symbol = "wALT";
    uint8 public constant decimals = 8;

    uint256 public totalSupply;
    address public bovedaPuenteAutorizada;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;
    mapping(bytes32 => bool) public hashesNativosProcesados;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event PuenteMint(address indexed destino, uint256 monto, bytes32 indexed hashBloqueAltruista);
    event PuenteBurn(address indexed origen, uint256 monto, string walletNativaDestinoALT);

    modifier soloBoveda() {
        require(msg.sender == bovedaPuenteAutorizada, "ALTRUISTA: Solo la boveda poscuantica puede acunar");
        _;
    }

    constructor(address _bovedaInicial) {
        bovedaPuenteAutorizada = _bovedaInicial;
    }

    function acunarDesdePuente(address destino, uint256 monto, bytes32 hashBloqueAltruista) external soloBoveda {
        require(!hashesNativosProcesados[hashBloqueAltruista], "ALTRUISTA: Bloque nativo ya liquidado");
        hashesNativosProcesados[hashBloqueAltruista] = true;
        totalSupply += monto;
        balanceOf[destino] += monto;
        emit PuenteMint(destino, monto, hashBloqueAltruista);
        emit Transfer(address(0), destino, monto);
    }

    function quemarHaciaRedNativa(uint256 monto, string calldata walletNativaDestinoALT) external {
        require(balanceOf[msg.sender] >= monto, "ALTRUISTA: Saldo insuficiente");
        balanceOf[msg.sender] -= monto;
        totalSupply -= monto;
        emit PuenteBurn(msg.sender, monto, walletNativaDestinoALT);
        emit Transfer(msg.sender, address(0), monto);
    }

    function transfer(address to, uint256 value) external returns (bool) {
        require(balanceOf[msg.sender] >= value, "ALTRUISTA: Saldo insuficiente");
        balanceOf[msg.sender] -= value;
        balanceOf[to] += value;
        emit Transfer(msg.sender, to, value);
        return true;
    }

    function approve(address spender, uint256 value) external returns (bool) {
        allowance[msg.sender][spender] = value;
        emit Approval(msg.sender, spender, value);
        return true;
    }

    function transferFrom(address from, address to, uint256 value) external returns (bool) {
        require(balanceOf[from] >= value, "ALTRUISTA: Saldo insuficiente");
        require(allowance[from][msg.sender] >= value, "ALTRUISTA: Limite no aprobado");
        allowance[from][msg.sender] -= value;
        balanceOf[from] -= value;
        balanceOf[to] += value;
        emit Transfer(from, to, value);
        return true;
    }
}
