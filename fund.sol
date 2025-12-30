// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import { AggregatorV3Interface }
from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    uint256 public minimumUsd = 5e18;
    address public owner;

    AggregatorV3Interface internal priceFeed;

    address[] public funders;
    mapping(address => uint256) public funderToAmount;

    constructor() {
        priceFeed = AggregatorV3Interface(
            0x694AA1769357215DE4FAC081bf1f309aDC325306
        );
        owner = msg.sender;
    }

    function fund() public payable {
        require(
            getConversionRate(msg.value) >= minimumUsd,
            "Didn't send enough ETH"
        );
        funders.push(msg.sender);
        funderToAmount[msg.sender] += msg.value;
    }

    function getPrice() public view returns (uint256) {
        (, int256 price, , ,) = priceFeed.latestRoundData();
        return uint256(price * 1e10);
    }

    function getConversionRate(uint256 ethAmount)
        public
        view
        returns (uint256)
    {
        uint256 price = getPrice();
        return (price * ethAmount) / 1e18;
    }

    function withdraw() public onlyowner {
        for (uint256 i = 0; i < funders.length; i++) {
            address funder = funders[i];
            funderToAmount[funder] = 0;
        }

        funders = new address[](0);

        (bool success, ) =
            payable(owner).call{value: address(this).balance}("");
        require(success, "Withdrawal failed");
    }

    modifier onlyowner() {
        require(msg.sender == owner, "You are not the owner");
        _;
    }
}
