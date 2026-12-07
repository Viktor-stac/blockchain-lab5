// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.7.0 <0.9.0;

/**
 * @title VendingMachine
 * @dev Вендинговая машина: продаёт виртуальные кексы (cupcakes) за ether.
 * Часть методов (symbol, balanceOf) соответствует интерфейсу токенов ERC-20.
 */
contract VendingMachine {

    // состояние контракта
    address public owner;                          // владелец машины
    mapping(address => uint) private cupcakeBalances; // адрес => количество кексов
    string private _symbol;                        // символ (название) кексов

    // при размещении: запоминаем владельца и символ, кладём в машину 100 кексов
    constructor(string memory symbol_) {
        owner = msg.sender;
        _symbol = symbol_;
        // address(this) - адрес самой вендинговой машины, а не владельца
        cupcakeBalances[address(this)] = 100;
    }

    // символ токена
    function symbol() public view returns (string memory) {
        return _symbol;
    }

    // баланс указанного аккаунта
    function balanceOf(address account) public view returns (uint) {
        return cupcakeBalances[account];
    }

    // сколько кексов осталось в машине
    function getVendingMachineBalance() public view returns (uint) {
        return cupcakeBalances[address(this)];
    }

    // пополнить машину может только владелец
    function refill(uint amount) public {
        require(msg.sender == owner, "Only the owner can refill.");
        cupcakeBalances[address(this)] += amount;
    }

    // покупка: payable-метод, цена 1 gwei (1e9 wei) за один кекс
    function purchase(uint amount) public payable {
        require(msg.value >= amount * 1 gwei, "You must pay at least 1 gwei per cupcake");
        require(cupcakeBalances[address(this)] >= amount, "Not enough cupcakes in stock to complete this purchase");
        cupcakeBalances[address(this)] -= amount;
        cupcakeBalances[msg.sender] += amount;
    }
}
