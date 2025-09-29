// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {SimpleStorage} from "./SimpleStorage.sol";

contract StorageFactory{

    // this is like a manager contract for other SimpleStorage contract
    // it can create its own simple storage contract, store the variable, and read it back all from the factory contract

    SimpleStorage[] public listOfSimpleStorageContracts;

    //creates new SimpleStorage contract via name imports
    function createSimpleStorageContract() public {
        SimpleStorage newSimpleStorageContract = new SimpleStorage();
        listOfSimpleStorageContracts.push(newSimpleStorageContract);
    }

    //store a new value using an index and array 
    function sfStore(uint256 _simpleStorageIndex, uint256 _newSimpleStorageNumber) public {
        SimpleStorage mySimpleStorage = listOfSimpleStorageContracts [_simpleStorageIndex];
        mySimpleStorage.store(_newSimpleStorageNumber);

    }

    //read stored values
    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){
        return listOfSimpleStorageContracts[_simpleStorageIndex].retrieve(); // does the as same longer var below 
        // SimpleStorage mySimpleStorage = listOfSimpleStorageContracts [_simpleStorageIndex];
        // return mySimpleStorage.retrieve();
    }
}