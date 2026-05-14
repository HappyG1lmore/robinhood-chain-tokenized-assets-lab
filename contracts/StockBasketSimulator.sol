// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract StockBasketSimulator {
    address public manager;
    string[] public symbols;
    uint256[] public weightsBps;

    event BasketRebalanced(string[] symbols, uint256[] weightsBps);

    modifier onlyManager() {
        _onlyManager();
        _;
    }

    function _onlyManager() internal view {
        require(msg.sender == manager, "not manager");
    }

    constructor() {
        manager = msg.sender;
    }

    function rebalance(string[] calldata newSymbols, uint256[] calldata newWeightsBps) external onlyManager {
        require(newSymbols.length == newWeightsBps.length, "length mismatch");
        uint256 total;
        for (uint256 i = 0; i < newWeightsBps.length; i++) {
            total += newWeightsBps[i];
        }
        require(total == 10000, "weights must equal 10000");

        delete symbols;
        delete weightsBps;

        for (uint256 i = 0; i < newSymbols.length; i++) {
            symbols.push(newSymbols[i]);
            weightsBps.push(newWeightsBps[i]);
        }

        emit BasketRebalanced(newSymbols, newWeightsBps);
    }

    function basketLength() external view returns (uint256) {
        return symbols.length;
    }
}
