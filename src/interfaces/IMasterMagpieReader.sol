// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
interface IMasterMagpieReader {
    function poolLength() external view returns (uint256);
    function registeredToken(uint256 pid) external view returns (address);
function tokenToPoolInfo(address token)
    external
    view
    returns (
        address stakingToken,
        uint256 allocPoint,
        uint256 lastRewardTimestamp,
        uint256 accRewardPerShare,
        address rewarder,
        address helper,
        bool helperNeedsHarvest
    );
    function getPoolInfo(address token)
    external
    view
    returns (
        uint256 emission,
        uint256 allocPoint,
        uint256 sizeOfPool,
        uint256 totalPoint
    );

}