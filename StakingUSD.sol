// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts@4.9.0/token/ERC20/ERC20.sol";

/**
 * @title Staking USD (sUSD)
 * @dev BEP-20 токен с фиксированной эмиссией 1 000 000 монет
 * @dev Привязка 1:1 к доллару США (номинальная, без механизма конвертации)
 * @dev Нельзя конвертировать/обменять через контракт - только отправлять
 * @dev Нет mint, нет burn, нет pause, нет whitelist
 */
contract StakingUSD is ERC20 {

    /**
     * @dev Конструктор: создаёт 1 000 000 sUSD на адрес деплоера
     * @notice Все монеты создаются один раз при развёртывании
     * @notice Дополнительная эмиссия невозможна
     * @notice Привязка 1:1 к USD - номинальная (1 sUSD = 1$)
     */
    constructor() ERC20("Staking USD", "sUSD") {
        // 1 000 000 монет с учётом 18 десятичных знаков
        uint256 initialSupply = 1_000_000 * 10 ** decimals();
        _mint(msg.sender, initialSupply);
    }

    /**
     * @dev Нет функции конвертации в USD или другие токены
     * @dev Единственное что можно делать - отправлять sUSD другим адресам
     * @dev Стандартные функции ERC-20:
     * - transfer() - отправить монеты
     * - transferFrom() - перевести от имени
     * - approve() - одобрить трату
     * - balanceOf() - проверить баланс
     * - totalSupply() - общая эмиссия (всегда 1 000 000)
     */
}здесь ваш текст
