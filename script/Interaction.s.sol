//SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {Script} from "forge-std/Script.sol";

contract mintBasicNft is Script {
    string public constant PUG =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";

    function run() public {
        address recentlyDeployedContract = DevOpsTools.get_most_recent_deployment("BasicNft", block.chainid);
        mintNftOnContract(recentlyDeployedContract);
    }

    function mintNftOnContract(address _recentlyDeployedContract) public {
        vm.startBroadcast();
        BasicNft(_recentlyDeployedContract).mintNft(PUG);
        vm.stopBroadcast();
    }
}
