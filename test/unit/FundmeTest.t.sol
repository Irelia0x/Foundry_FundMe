// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundme} from "../../script/DeployFundme.s.sol";

contract FundmeTest is Test {
    FundMe fundme;
    DeployFundme deployFundMe;
    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant START_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;

    function setUp() external {
        deployFundMe = new DeployFundme();
        fundme = deployFundMe.run();
        vm.deal(USER, START_BALANCE);
    }

    /*    function testifMINIMUM_USD_isfive() external {
        assertEq(fundme.MINIMUM_USD(), 5e18);
    } */

    function testOwnerIsMsgSender() public view {
        assertEq(fundme.getowner(), msg.sender);
    }

    function testPriceFeedVersionIsAccurate() public view {
        if (block.chainid == 11155111) {
            uint256 version = fundme.getVersion();
            console.log(version);
            assertEq(version, 4);
        } else if (block.chainid == 1) {
            uint256 version = fundme.getVersion();
            console.log(version);
            assertEq(version, 6);
        }
    }

    function testfundmefails() public {
        vm.expectRevert();
        fundme.fund();
    }

    function testFundedUpatesFundedDataStructers() public {
        vm.prank(USER);
        fundme.fund{value: SEND_VALUE}();
        uint256 amountFunded = fundme.getaddresstoamountfunded(USER);
        assertEq(amountFunded, SEND_VALUE);
    }

    function testaddfundertoArray() public {
        vm.prank(USER);
        fundme.fund{value: SEND_VALUE}();
        address thefunderaddress = fundme.getFunder(0);
        assertEq(thefunderaddress, USER);
    }

    modifier funded() {
        vm.prank(USER);
        fundme.fund{value: SEND_VALUE}();
        _;
    }

    function testOnlyownercanwithdraw() public funded {
        vm.prank(USER);
        vm.expectRevert();
        fundme.withdraw();
    }

    function testWithdrawWithAsingleFunder() public funded {
        //arrange
        uint256 startingownerbalance = fundme.getowner().balance;
        uint256 startingfundmebalance = address(fundme).balance;

        //Acct
        uint256 gasStart = gasleft(); // 1000
        vm.txGasPrice(GAS_PRICE);
        vm.prank(fundme.getowner());
        fundme.withdraw();
        uint256 gasEnd = gasleft(); // 800
        uint gasUsed = (gasStart - gasEnd) * tx.gasprice;
        console.log(gasUsed);

        //assert
        uint256 endingownerbalance = fundme.getowner().balance;
        uint256 endingfundmebalance = address(fundme).balance;
        assertEq(endingfundmebalance, 0);
        assertEq(
            startingownerbalance + startingfundmebalance,
            endingownerbalance
        );
    }

    function testWithdrawWithAsingleFundercheaper() public funded {
        //arrange
        uint256 startingownerbalance = fundme.getowner().balance;
        uint256 startingfundmebalance = address(fundme).balance;

        //Acct
        uint256 gasStart = gasleft(); // 1000
        vm.txGasPrice(GAS_PRICE);
        vm.prank(fundme.getowner());
        fundme.cheaperWithdraw();
        uint256 gasEnd = gasleft(); // 800
        uint gasUsed = (gasStart - gasEnd) * tx.gasprice;
        console.log(gasUsed);

        //assert
        uint256 endingownerbalance = fundme.getowner().balance;
        uint256 endingfundmebalance = address(fundme).balance;
        assertEq(endingfundmebalance, 0);
        assertEq(
            startingownerbalance + startingfundmebalance,
            endingownerbalance
        );
    }

    function testWithdrawFromMultipleFunders() public funded {
        //Arrange
        uint160 numberofFunders = 10;
        uint160 startingFunderIndex = 1;
        for (uint160 i = startingFunderIndex; i < numberofFunders; i++) {
            // hoax(address(i), SEND_VALUE) = vm.prank(address(i)) + give them SEND_VALUE ETH
            hoax(address(i), SEND_VALUE);
            fundme.fund{value: SEND_VALUE}();
        }
        uint256 startingownerbalance = fundme.getowner().balance;
        uint256 startingfundmebalance = address(fundme).balance;

        vm.startPrank(fundme.getowner());
        fundme.withdraw();
        vm.stopPrank();

        assert(address(fundme).balance == 0);
        assert(
            startingfundmebalance + startingownerbalance ==
                fundme.getowner().balance
        );
    }
}
