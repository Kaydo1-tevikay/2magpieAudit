// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ImWomSV {
    // 1. Add the state variables (render as functions)
    function totalAmountInCoolDown() external view returns (uint256);

    // 2. Add the View functions
    function totalLocked() external view returns (uint256);
    function getUserTotalLocked(address _user) external view returns (uint256);
    function getUserUnlockSlotLength(address _user) external view returns (uint256);
    function getFullyUnlock(address _user) external view returns (uint256);
    function getRewardablePercentWAD(address _user) external view returns (uint256);
    function getNextAvailableUnlockSlot(address _user) external view returns (uint256);

    // 3. Add the State-Changing functions
    function lock(uint256 _amount) external;
    function startUnlock(uint256 _amountToCoolDown) external;
    function unlock(uint256 _slotIndex) external;
    function cancelUnlock(uint256 _slotIndex) external;
    function getUnlockSlot(address user, uint256 index)
    external
    view
    returns (uint256 amount, uint256 unlockTime);

function isFullyUnlocked(address user)
    external
    view
    returns (bool);

function canUnlock(address user, uint256 index)
    external
    view
    returns (bool);

}