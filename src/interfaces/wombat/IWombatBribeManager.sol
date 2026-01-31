// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "./IWombatVoter.sol";
import "./IWombatStaking.sol";

interface IWombatBribeManager {
    function voter() external view returns (IWombatVoter);
    function wombatStaking() external view returns (address);
    function rewardTokens(address lpToken, uint256 index) external view returns (address);
    function rewardsLen(address lpToken) external view returns (uint256);
    function vote(address[] calldata _lps, int256[] calldata _deltas) external;
    function userTotalVotedInVlmgp(address) external view returns (uint256);
}