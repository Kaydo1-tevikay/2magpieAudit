// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IWombatVoter {
    struct GaugeInfo {
        uint256 weight;
        uint256 cap; // Added this to prevent "Member not found" errors
    }

    struct GaugeWeight {
        uint256 weight;
    }

    function infos(address lp) external view returns (GaugeInfo memory);
    function weights(address lp) external view returns (GaugeWeight memory);
    function vote(address[] calldata _lpTokens, int256[] calldata _deltas) external;
    function getGaugeAddr(address _lpToken) external view returns (address);
    function wmx() external view returns (address);
}

interface IWombatGauge {
    function deposit(uint256 _amount) external;
    function withdraw(uint256 _amount) external;
    function claim() external;
    function lpToken() external view returns (address);
}