// SPDX-License-Identifier: MIT
// Copyright (c) 2025 YourName
// Released under the MIT License

pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract FixedMintToken is ERC20, Ownable {
    uint256 public constant MINT_AMOUNT = 100000 * 10**18; // exactly 100,000 tokens
    mapping(address => bool) public hasMinted;

    constructor() ERC20("MyToken", "MTK") Ownable(msg.sender) {}

    function mint() external {
        require(!hasMinted[msg.sender], "You have already minted");
        hasMinted[msg.sender] = true;
        _mint(msg.sender, MINT_AMOUNT);
    }
}
