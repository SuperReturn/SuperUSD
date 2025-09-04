// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.21;

import {ERC20} from "@solmate/tokens/ERC20.sol";

contract PharosTestnetAddresses {
    // Liquid Ecosystem
    address public deployerAddress = 0xfC77dA095A42F42b275A77346F9471354B678496;
    address public dev0Address = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;
    address public dev1Address = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;
    // address public liquidV1PriceRouter = 0x693799805B502264f9365440B93C113D86a4fFF5;
    // should be a multisig address!
    address public liquidPayoutAddress = 0x8Ab8aEEf444AeE718A275a8325795FE90CF162c4;

    address public ccipRouter = 0x0BF3dE8c5D3e8A2B34D2BEeB17ABfCeBaf363A59; // ?

    ERC20 public USDAI = ERC20(0x874bCD1AfDfb0864F9362b79B61e37b5c1c9d574); // ?

    ERC20 public USDC = ERC20(0x72df0bcd7276f2dFbAc900D1CE63c272C4BCcCED); // pharos testnet
    ERC20 public USDT = ERC20(0xD4071393f8716661958F766DF660033b3d35fD29); // pharos testnet
    ERC20 public WBTC = ERC20(0x8275c526d1bCEc59a31d673929d3cE8d108fF5c7); // pharos testnet
    ERC20 public WETH = ERC20(0x4E28826d32F1C398DED160DC16Ac6873357d048f); // pharos testnet
    ERC20 public WPHRS = ERC20(0x3019B247381c850ab53Dc0EE53bCe7A07Ea9155f); // pharos testnet
}
