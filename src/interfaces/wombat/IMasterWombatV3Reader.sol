// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IMasterWombatV3Reader {
    // This is a stub to allow the project to compile for audit research.
struct WombatV3Pool {
        address lpToken;
        address rewarder;
        uint256 allocPoint;
        uint256 lastRewardTimestamp;
        uint256 accWomPerShare;
    }
    function cash() external view returns (uint256);
    function poolInfoV3(uint256 pid) external view returns (WombatV3Pool memory);
}
