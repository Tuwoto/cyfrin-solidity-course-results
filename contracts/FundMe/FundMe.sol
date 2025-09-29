// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

// get price data
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import{PriceConverter} from "./PriceConverter.sol";

error NotOwner();

contract FundMe {
    using PriceConverter for uint256;

    // allow users send money & set a minimum 
    // use a PriceConverter library for math
    
    uint256 public constant MINIMUM_USD = 5e18;

    address [] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded;

    address public owner;

    constructor() {
        owner = msg.sender;
    }
    
    function fund() public payable {
        require(msg.value.getConversionRate() >= MINIMUM_USD, "The value is lower than the minimum set");
        funders.push(msg.sender); 
        addressToAmountFunded[msg.sender] += msg.value; // = addressToAmountFunded[msg.sender] + msg.value;
    }

   function withdraw() public onlyOwner {    
    // for loop 
    for(uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++){
        address funder = funders[funderIndex];
        addressToAmountFunded[funder] = 0;
    }
    // reset the array
    funders = new address[](0);
    // withdraw using call (instead of send or transfer)
    (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
    require(callSuccess, "Call failed");
   }

   modifier onlyOwner(){
   //require(msg.sender == owner, "Sender is not the owner");
   if (msg.sender != owner) revert NotOwner();
    _;  // execute the require before the function
   }

   // the scenorio for handling direct funds sent to the contract wihtout calling a function
   receive() external payable {
    fund();
   }

   fallback() external payable {
    fund();
   }

}