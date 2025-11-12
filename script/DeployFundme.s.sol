// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundme is Script {
    function run() external returns (FundMe) {
        HelperConfig helperconfig = new HelperConfig();
        address currentaddress = helperconfig.currentNetwork();

        // After Start Broadcast anything costs gas but before it it doesnt
        vm.startBroadcast();
        FundMe fundMe = new FundMe(currentaddress);
        vm.stopBroadcast();
        return fundMe;
    }
}
