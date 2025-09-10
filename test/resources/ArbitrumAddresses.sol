// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.21;

import {ERC20} from "@solmate/tokens/ERC20.sol";

contract ArbitrumAddresses {
    // Liquid Ecosystem
    address public deployerAddress = 0x1f082348a1f3C9eDfc31374913E0817055BA5F88;
    address public dev0Address = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;
    address public dev1Address = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;
    // address public liquidV1PriceRouter = 0x693799805B502264f9365440B93C113D86a4fFF5;
    // should be a multisig address!
    address public liquidPayoutAddress = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;

    address public ccipRouter = 0x141fa059441E0ca23ce184B6A78bafD2A517DdE8; // arbitrum

    ERC20 public USDAI = ERC20(0x15f3Ee2F609FBAe0bC48E3a071D66DD917C682EB);

    ERC20 public USDC = ERC20(0xaf88d065e77c8cC2239327C5EDb3A432268e5831); // arbitrum
    ERC20 public WETH = ERC20(0x82aF49447D8a07e3bd95BD0d56f35241523fBab1); // arbitrum
}