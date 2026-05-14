// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ComplianceTransferHookMock} from "../contracts/ComplianceTransferHookMock.sol";
import {StockBasketSimulator} from "../contracts/StockBasketSimulator.sol";
import {TokenizedAssetRegistry} from "../contracts/TokenizedAssetRegistry.sol";

contract TokenizedAssetsTest {
    function testCreateAssetAndDeactivate() external {
        TokenizedAssetRegistry registry = new TokenizedAssetRegistry();

        uint256 assetId = registry.createAsset("RHOD", "stock-simulator", "ipfs://asset-rhod");
        registry.setActive(assetId, false);

        (string memory symbol,, address issuer,, bool active) = registry.assets(assetId);
        assertStringEq(symbol, "RHOD", "symbol");
        assertEq(issuer, address(this), "issuer");
        assertTrue(!active, "inactive");
    }

    function testBasketRebalanceRequiresExactWeights() external {
        StockBasketSimulator basket = new StockBasketSimulator();

        string[] memory symbols = new string[](3);
        symbols[0] = "HOOD";
        symbols[1] = "COIN";
        symbols[2] = "SPY";

        uint256[] memory weights = new uint256[](3);
        weights[0] = 4000;
        weights[1] = 3500;
        weights[2] = 2500;

        basket.rebalance(symbols, weights);

        assertEq(basket.basketLength(), 3, "basket length");
    }

    function testComplianceTransferHook() external {
        ComplianceTransferHookMock hook = new ComplianceTransferHookMock();
        address investorA = address(0xA11CE);
        address investorB = address(0xB0B);

        hook.setAllowlisted(investorA, true);
        hook.setAllowlisted(investorB, true);

        assertTrue(hook.canTransfer(investorA, investorB, 1 ether), "allowed");
        assertTrue(!hook.canTransfer(investorA, address(0xBAD), 1 ether), "blocked");
    }

    function assertEq(uint256 actual, uint256 expected, string memory message) internal pure {
        if (actual != expected) revert(message);
    }

    function assertEq(address actual, address expected, string memory message) internal pure {
        if (actual != expected) revert(message);
    }

    function assertStringEq(string memory actual, string memory expected, string memory message) internal pure {
        if (keccak256(bytes(actual)) != keccak256(bytes(expected))) revert(message);
    }

    function assertTrue(bool value, string memory message) internal pure {
        if (!value) revert(message);
    }
}
