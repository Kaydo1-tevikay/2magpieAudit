// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IWombatBribeManagerReader {
    // Add these two functions which MagpieReader.sol is looking for on lines 283-284
    function voter() external view returns (address);
    function wombatStaking() external view returns (address);

    function rewardTokens(address lpToken, uint256 index) external view returns (address);
    function rewardsLen(address lpToken) external view returns (uint256);
}