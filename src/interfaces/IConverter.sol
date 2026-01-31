// SPDX-License-Identifier: MIT
// OpenZeppelin Contracts v4.4.1 (token/ERC20/IERC20.sol)

pragma solidity ^0.8.0;

/**
 * @dev Interface of the ERC20 standard as defined in the EIP.
 */
interface IConverter {

    function convert(uint256 _amount) external;

    function deposit(uint256 _amount) external;

function convertFor(
        uint256 _amount,
        uint256 _convertRatio,
        uint256 _minRec,
        address _receiver,
        uint256 _type
    ) external;
    }