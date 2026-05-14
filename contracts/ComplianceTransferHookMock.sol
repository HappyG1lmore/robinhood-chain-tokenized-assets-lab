// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract ComplianceTransferHookMock {
    mapping(address => bool) public allowlisted;

    event AllowlistUpdated(address indexed account, bool allowed);

    function setAllowlisted(address account, bool allowed) external {
        allowlisted[account] = allowed;
        emit AllowlistUpdated(account, allowed);
    }

    function canTransfer(address from, address to, uint256 amount) external view returns (bool) {
        return amount > 0 && allowlisted[from] && allowlisted[to];
    }
}
