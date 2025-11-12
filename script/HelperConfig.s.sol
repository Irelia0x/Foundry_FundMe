// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/mockV3Aggregator.sol";

contract HelperConfig is Script {
    struct Networkconfig {
        address pricefeed;
    }

    Networkconfig public currentNetwork;

    constructor() {
        if (block.chainid == 11155111) {
            currentNetwork = getseploiaEthconfig();
        } else {
            currentNetwork = getorcreateanvilconfig();
        }
    }

    function getseploiaEthconfig() public pure returns (Networkconfig memory) {
        Networkconfig memory sepoliaETHaddress = Networkconfig({
            pricefeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaETHaddress;
    }

    function getorcreateanvilconfig() public returns (Networkconfig memory) {
        if (currentNetwork.pricefeed != address(0)) {
            return currentNetwork;
        }

        vm.startBroadcast();
        MockV3Aggregator mockpricefeed = new MockV3Aggregator(8, 2000e8);
        vm.stopBroadcast();

        Networkconfig memory anvilconfigaddress = Networkconfig({
            pricefeed: address(mockpricefeed)
        });
        return anvilconfigaddress;
    }
}
