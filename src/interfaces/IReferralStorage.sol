// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IReferralStorage {
    function updateTotalFactor(address user) external;
    function codeOwners(bytes32) external view returns (address);
    function getMyRefererInfo(address _account) external view returns (bytes32, address);
    function forceSetCodeOwner(bytes32 _code, address _newAccount) external;
    function setReferrerTier(address _account, uint256 _tierId) external;
    function setTier(uint256 _tierId, uint256 _rewardPercentage) external;
    function setSharePercent(uint256 _sharePercent) external;
    function trigger(address _user, uint256 _rewardAmount) external;
}

