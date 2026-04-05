// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {BasicNft} from "../src/BasicNft.sol";
import {DeployBasicNft} from "../script/DeployBasicNft.s.sol";

contract basicNFTTest is Test {
    DeployBasicNft public deployerBasicNft;
    BasicNft public basicNft;
    string public constant PUG =
        "ipfs://bafybeig37ioir76s7mg5oobetncojcm3c3hxasyd4rvid4jqhy4gkaheg4/?filename=0-PUG.json";
    address USER = makeAddr("user");

    function setUp() public {
        deployerBasicNft = new DeployBasicNft();
        basicNft = deployerBasicNft.run();
    }

    function testIsNftNameAsExpected() public view {
        string memory realName = basicNft.name();
        bytes memory expectedName = abi.encodePacked("bigBoy");
        bytes memory realNameToBytes = abi.encodePacked(realName);
        bytes32 expectNameHash = keccak256(expectedName);
        bytes32 realNameHash = keccak256(realNameToBytes);
        assertEq(expectNameHash, realNameHash);
    }

    function testMintNftAndCheckBalance() public {
        vm.prank(USER);
        basicNft.mintNft(PUG);
        assert(basicNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(PUG)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}
