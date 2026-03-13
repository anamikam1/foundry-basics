//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {StdCheats} from "forge-std/StdCheats.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/interactions.s.sol";

contract FundMeTestIntegration is Test {
    FundMe fundMe;
    DeployFundMe deployFundMe;
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant GAS_PRICE = 1;
    uint256 constant STARTING_BALANCE = 10 ether;
    uint160 public constant USER_NUMBER = 50;
    address public constant USER = address(USER_NUMBER);

     function setUp() external {
        deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER, STARTING_BALANCE);
    }


   /* function testUserCanFundInteractions() public {
      FundFundMe fundFundMe = new FundFundMe();
      vm.deal(USER, STARTING_BALANCE);
      vm.prank(USER);
     fundFundMe.fundFundMe{value: SEND_VALUE}(address(fundMe));

    address funder = fundMe.getFunder(0);
    assertEq(funder, USER);
    }
    */



    function testUserCanFundInteractions() public {
    vm.deal(USER, 1 ether);

    vm.prank(USER);
    fundMe.fund{value: 0.1 ether}();

    address funder = fundMe.getFunder(0);
    assertEq(funder, USER);

    vm.prank(fundMe.getOwner());
    fundMe.withdraw();

    assert(address(fundMe).balance == 0);
}




}
