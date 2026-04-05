// SPDX-License-Identifier:MIT
pragma solidity ^0.8.19;
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract BasicNft is ERC721 {
    uint256 private s_nftCount;
    mapping(uint256 => string) s_TokenIdToUri;

    constructor() ERC721("bigBoy", "bb") {
        s_nftCount = 0;
    }

    function mintNft(string memory _tokenUri) public {
        s_TokenIdToUri[s_nftCount] = _tokenUri;
        _safeMint(msg.sender, s_nftCount);
        s_nftCount++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        return s_TokenIdToUri[tokenId];
    }
}
