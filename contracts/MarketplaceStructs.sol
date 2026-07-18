Certik-NFTMarketplace-Lab

README.md

contracts/

    NFTMarketplace.sol

    MarketplaceStorage.sol

    MarketplaceEvents.sol

    MarketplaceErrors.sol

    MarketplaceStructs.sol

    MarketplaceModifiers.sol

    MarketplaceViews.sol

    MarketplaceAdmin.sol

    MarketplaceFees.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

library MarketplaceStructs {

    struct Listing {
        uint256 listingId;
        address seller;
        address nftContract;
        uint256 tokenId;
        uint256 price;
        bool active;
        uint256 createdAt;
    }

    struct Offer {
        address buyer;
        uint256 amount;
        uint256 createdAt;
        bool active;
    }

    struct SaleRecord {
        uint256 listingId;
        address buyer;
        address seller;
        uint256 price;
        uint256 soldAt;
    }

    struct UserStats {
        uint256 totalListings;
        uint256 totalSales;
        uint256 totalPurchases;
        uint256 volume;
    }
}// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

abstract contract MarketplaceModifiers {

    address public owner;

    bool public paused;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "Marketplace paused");
        _;
    }

    modifier validAddress(address user) {
        require(user != address(0), "Zero address");
        _;
    }

    modifier validPrice(uint256 price) {
        require(price > 0, "Invalid price");
        _;
    }
}
