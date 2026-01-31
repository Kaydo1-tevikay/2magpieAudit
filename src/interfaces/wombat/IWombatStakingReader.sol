// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IWombatStakingReader {
    struct WombatStakingPool {
        uint256 rewardRate;
        uint256 totalStaked;
        uint256 allocPoint;
        uint256 lastRewardTime;
    }
    function masterWombat() external view returns (address);

    function pools(address lpToken)
        external
        view
        returns (WombatStakingPool memory);
}
