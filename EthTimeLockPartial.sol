// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EthTimeLockPartial {
    struct DepositInfo {
        uint256 amount;
        uint256 startTime;
        uint256 unlockTime;
    }

    mapping(address => DepositInfo) public deposits;

    event Deposited(address indexed user, uint256 amount, uint256 startTime, uint256 unlockTime);
    event Withdrawn(address indexed user, uint256 amount, uint256 remaining, uint256 when);

    error ZeroAmount();
    error ZeroDuration();
    error ValueMismatch();
    error ExistingActiveLock();
    error StillLocked(uint256 nowTime, uint256 unlockTime);
    error InsufficientLockedBalance();
    error TransferFailed();

    /// @notice Deposit ETH with a lock time.
    function deposit(uint256 amountWei, uint256 lockDuration) external payable {
        if (amountWei == 0) revert ZeroAmount();
        if (lockDuration == 0) revert ZeroDuration();
        if (msg.value != amountWei) revert ValueMismatch();

        DepositInfo storage d = deposits[msg.sender];

        // If there's still a lock and time hasn't expired, block new deposit
        if (d.amount != 0 && block.timestamp < d.unlockTime) revert ExistingActiveLock();

        // If previous lock expired, overwrite with new one
        d.amount = amountWei;
        d.startTime = block.timestamp;
        d.unlockTime = block.timestamp + lockDuration;

        emit Deposited(msg.sender, amountWei, d.startTime, d.unlockTime);
    }

    /// @notice Withdraw any amount up to the locked amount after unlock time.
    function withdraw(uint256 amountWei) external {
        if (amountWei == 0) revert ZeroAmount();

        DepositInfo storage d = deposits[msg.sender];
        if (block.timestamp < d.unlockTime) revert StillLocked(block.timestamp, d.unlockTime);
        if (d.amount < amountWei) revert InsufficientLockedBalance();

        d.amount -= amountWei;

        (bool ok, ) = payable(msg.sender).call{value: amountWei}("");
        if (!ok) revert TransferFailed();

        emit Withdrawn(msg.sender, amountWei, d.amount, block.timestamp);
    }

    /// @notice View full status of your lock
    function getStatus(address user)
        external
        view
        returns (
            uint256 amount,
            uint256 startTime,
            uint256 unlockTime,
            uint256 nowTime,
            uint256 secondsLeft,
            uint256 contractBalance,
            uint256 userWalletBalance
        )
    {
        DepositInfo memory d = deposits[user];
        amount = d.amount;
        startTime = d.startTime;
        unlockTime = d.unlockTime;
        nowTime = block.timestamp;
        secondsLeft = (amount == 0 || nowTime >= unlockTime) ? 0 : (unlockTime - nowTime);
        contractBalance = address(this).balance;
        userWalletBalance = user.balance;
    }
}