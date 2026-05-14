// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ComplianceTransferHookMock} from "../contracts/ComplianceTransferHookMock.sol";
import {StockBasketSimulator} from "../contracts/StockBasketSimulator.sol";
import {TokenizedAssetRegistry} from "../contracts/TokenizedAssetRegistry.sol";

interface Vm {
    function envUint(string calldata key) external view returns (uint256);
    function serializeAddress(string calldata objectKey, string calldata valueKey, address value)
        external
        returns (string memory json);
    function serializeUint(string calldata objectKey, string calldata valueKey, uint256 value)
        external
        returns (string memory json);
    function startBroadcast(uint256 privateKey) external;
    function stopBroadcast() external;
    function writeJson(string calldata json, string calldata path) external;
}

contract DeployRobinhoodChainLab {
    Vm private constant VM = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));
    uint256 private constant ROBINHOOD_CHAIN_TESTNET_ID = 46630;

    function run()
        external
        returns (TokenizedAssetRegistry registry, StockBasketSimulator basket, ComplianceTransferHookMock hook)
    {
        require(block.chainid == ROBINHOOD_CHAIN_TESTNET_ID, "wrong chain");

        uint256 deployerPrivateKey = VM.envUint("W0_PRIVATE_KEY");

        VM.startBroadcast(deployerPrivateKey);
        registry = new TokenizedAssetRegistry();
        basket = new StockBasketSimulator();
        hook = new ComplianceTransferHookMock();
        VM.stopBroadcast();

        string memory json = "deployment";
        VM.serializeAddress(json, "registry", address(registry));
        VM.serializeAddress(json, "basket", address(basket));
        VM.serializeAddress(json, "complianceHook", address(hook));
        string memory finalJson = VM.serializeUint(json, "chainId", block.chainid);
        VM.writeJson(finalJson, "reports/deployments.json");
    }
}
