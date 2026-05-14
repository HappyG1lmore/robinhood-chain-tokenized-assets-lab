// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ComplianceTransferHookMock} from "../contracts/ComplianceTransferHookMock.sol";
import {StockBasketSimulator} from "../contracts/StockBasketSimulator.sol";
import {TokenizedAssetRegistry} from "../contracts/TokenizedAssetRegistry.sol";

interface InteractVm {
    function envAddress(string calldata key) external view returns (address);
    function envUint(string calldata key) external view returns (uint256);
    function startBroadcast(uint256 privateKey) external;
    function stopBroadcast() external;
}

contract InteractRobinhoodChainLab {
    InteractVm private constant VM = InteractVm(address(uint160(uint256(keccak256("hevm cheat code")))));
    uint256 private constant ROBINHOOD_CHAIN_TESTNET_ID = 46630;

    function run() external {
        require(block.chainid == ROBINHOOD_CHAIN_TESTNET_ID, "wrong chain");

        uint256 operatorPrivateKey = VM.envUint("W0_PRIVATE_KEY");
        address registryAddress = VM.envAddress("RH_REGISTRY_ADDRESS");
        address basketAddress = VM.envAddress("RH_BASKET_ADDRESS");
        address hookAddress = VM.envAddress("RH_HOOK_ADDRESS");
        address investorA = VM.envAddress("RH_INVESTOR_A");
        address investorB = VM.envAddress("RH_INVESTOR_B");

        VM.startBroadcast(operatorPrivateKey);

        TokenizedAssetRegistry(registryAddress).createAsset("RH-RWA-USDG", "tokenized-rwa-basket", "ipfs://rh-rwa-usdg");

        string[] memory symbols = new string[](3);
        symbols[0] = "HOOD";
        symbols[1] = "USDG";
        symbols[2] = "WETH";

        uint256[] memory weights = new uint256[](3);
        weights[0] = 5000;
        weights[1] = 3000;
        weights[2] = 2000;

        StockBasketSimulator(basketAddress).rebalance(symbols, weights);

        ComplianceTransferHookMock(hookAddress).setAllowlisted(investorA, true);
        ComplianceTransferHookMock(hookAddress).setAllowlisted(investorB, true);

        VM.stopBroadcast();
    }
}
