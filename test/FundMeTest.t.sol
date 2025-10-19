// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {DeployFundMe} from "../script/DeployFundMe.s.sol";

contract FundMeTest is Test{
    FundMe fundMe;

    function setUp() public {
        DeployFundMe deployer = new DeployFundMe();
        fundMe = deployer.run();
        // fundMe = new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    function testPriceVersion() public {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
    
}