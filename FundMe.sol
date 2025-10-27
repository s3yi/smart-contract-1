// Get funds from users
// withdraw funds
// set minimum funding value in USD

// SPDX-License-Identifier: MIT
pragma solidity  ^0.8.18;


import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {PriceConverter} from "contracts/PriceConverter.sol";

//constant,immutable

error NotOwner();

contract FundMe {
    using PriceConverter for uint256;

    uint256 public constant MINIMUM_USD = 50 * 1e18;
    //21,415 gas - Constant
    //23,515 gas - non-COnstant

    mapping(address => uint256) public addressToAmountFunded;
     address[] public funders;

    address public immutable i_owner;
    uint256 public constant MINIMUM_USD = 5 * 10e18;
    //21,508 gas - immutable
    //23,644 gas - non-immutable

    constructor() {
        i_owner = msg.sender;
    }


    function fund() public payable {
        // Allow users to send $
        // Have a minimum $ sent $5
        // how do we send ETH to this contract?
       
    require(msg.value.getConversionRate () >= MINIMUM_USD, "didn't send enough ETH"); //1e18 = 1 ETH = 1*10^18
    addressToAmountFunded[msg.sender] += msg.value;
    funders.push(msg.sender);
        
        // what is revert - undo any actions that have been done, and send the remaining gas back
    }

    function withdraw() public onlyOwner {
        // for loop
        // [1,2,3,4] elements
        // 0,1,2,3 indexes
        // for{/*starting index, ending index, stop amount*/}
        for(uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++){
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }
        //reset array
        funders = new address[](0);
        // transfer
        //msg.sender = address
        //payable(msg.sender) = payable address
        //payable (msg.sender).transfer(address(this).balance);

         //send 
        //  bool sendSuccess = payable(msg.sender).send(address(this).balance);
        //  require(sendSuccess, "Send failed");

          //call
         (bool callSuccess, ) = payable(msg.sender).call{value: address(this).balance}("");
         require(callSuccess, "Call failed");

       
    }
    function getVersion() public view (uint256) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface ();
        return priceFeed.version();
    }

   modifier onlyOwner {
   require(msg.sender == i_owner, "sender is not owner!");
//    if(msg.sender != i_owner) { revert NotOwner();}
    _i 
   }

   // What happens if someone sends this contract ETH without calling the fund 

   receive() external payable {
    fund();
    }

    fallback() external payable{
        fund();
    }
   //receive()
   // fallback()
    
   }
   
