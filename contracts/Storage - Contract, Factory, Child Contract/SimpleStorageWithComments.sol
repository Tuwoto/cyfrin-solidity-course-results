// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {
    // Basic types: bollean (true/false), uint (unsigned integer, a positive whole number - no decimals), int (whole number)
    // bool hasFavoriteNumber = true;
    // uint256 favoriteNumber = 11; // uint defaults to uint256 
    // int256 favoriteInt = -11;
    // string favoriteNumberInText = "11";
    // address myAddress = 0x0000000000000000000000000000000000000000;
    // bytes32 favoriteBytes32 = "cat";

    // Default values of variables if no value is given: 
    // uint256 favoriteNumber; // 0
    // bool hasFavoriteNumber; // false
    // address myAddress; // 0x0000000000000000000000000000000000000000
    // bytes32 favoriteBytes32; // empty string

     uint256  myFavoriteNumber; // if "public" not specified the default is "internal"
     // public creates a getter function

     // uint256[] listOfFavoriteNumbers; // array - start countin with 0. 
     struct Person {
        uint256 favoriteNumber;
        string name;
     }

     // Person public pat = Person({favoriteNumber: 7, name:"Pat"}) // Person(7, "Pat");

     // dynamic array 
     Person[] public listOfPeople; // [] empty list

     mapping(string => uint256) public nameToFavoriteNumber;


    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;

    }

    // below does the same as "uint public" 
    // "view", "pure" - to read state; disallow updating state 
    // "retrieve" does update state
    function retrieve() public view returns(uint256){
        return myFavoriteNumber;
    }

    //function to add people to the list (array)
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }

}

