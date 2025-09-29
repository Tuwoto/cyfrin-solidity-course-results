// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {SimpleStorage} from "./SimpleStorage.sol";

// 1. make it inherit all of the functionality of the SimpleStorage contract - child contract
// 2. override a function 

contract AddStorage is SimpleStorage {
    // overrrides 
    // add "virtual" in the original contract to make a function overridable
    function store(uint256 _newNumber) public override {
        myFavoriteNumber = _newNumber + 5;
    } 

}