// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface ILBRouter {
    enum Version {
        V1,
        V2,
        V2_1
    }

    // This is the struct the compiler is looking for now
    struct Path {
        uint256[] pairBinSteps;
        Version[] versions;
        address[] tokenPath;
    }

    function swapExactTokensForTokens(
        uint256 amountIn,
        uint256 amountOutMin,
        Path calldata path, // Note: Path is often used here
        address to,
        uint256 deadline
    ) external returns (uint256 amountOut);
}
