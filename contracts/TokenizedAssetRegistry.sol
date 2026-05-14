// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract TokenizedAssetRegistry {
    struct TokenizedAsset {
        string symbol;
        string assetClass;
        address issuer;
        string metadataURI;
        bool active;
    }

    uint256 public nextAssetId = 1;
    mapping(uint256 => TokenizedAsset) public assets;

    event AssetCreated(uint256 indexed assetId, string symbol, string assetClass, address indexed issuer);
    event AssetStatusChanged(uint256 indexed assetId, bool active);

    function createAsset(string calldata symbol, string calldata assetClass, string calldata metadataURI)
        external
        returns (uint256 assetId)
    {
        require(bytes(symbol).length > 0, "symbol empty");
        require(bytes(metadataURI).length > 0, "uri empty");

        assetId = nextAssetId++;
        assets[assetId] = TokenizedAsset({
            symbol: symbol, assetClass: assetClass, issuer: msg.sender, metadataURI: metadataURI, active: true
        });

        emit AssetCreated(assetId, symbol, assetClass, msg.sender);
    }

    function setActive(uint256 assetId, bool active) external {
        TokenizedAsset storage asset = assets[assetId];
        require(msg.sender == asset.issuer, "not issuer");
        asset.active = active;
        emit AssetStatusChanged(assetId, active);
    }
}
