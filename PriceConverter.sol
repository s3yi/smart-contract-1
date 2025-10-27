// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";


contract PriceConverter{
     function getPrice() internal view returns(uint256){
    // address 0x36e5629A58EEa67b6F0937D5B15A3a9036a69064
    // ABI
    AggregatorV3Interface priceFeed = AggregatorV3Interface(0x36e5629A58EEa67b6F0937D5B15A3a9036a69064);
    (,int256 price,,,) = priceFeed.latestRoundData();
    return uint256(price *1e10);

    
   }
   function getConversionRate(uint256 ethAmount) internal view returns (uint256){
    //1 eth?
    uint256 ethPrice = getPrice();
    uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
    return ethAmountInUsd;
   }

   function getVersion() internal view returns (uint256) {
        return AggregatorV3Interface(0x36e5629A58EEa67b6F0937D5B15A3a9036a69064).version();
   }
}