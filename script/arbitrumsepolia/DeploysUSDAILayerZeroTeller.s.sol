// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.21;

import {Deployer} from "src/helper/Deployer.sol";
import {RolesAuthority, Authority} from "@solmate/auth/authorities/RolesAuthority.sol";
import {ContractNames} from "resources/ContractNames.sol";
// import {MainnetAddresses} from "test/resources/MainnetAddresses.sol";
import {ArbitrumSepoliaAddresses} from "test/resources/ArbitrumSepoliaAddresses.sol";
import {LayerZeroTeller} from
    "src/base/Roles/CrossChain/Bridges/LayerZero/LayerZeroTeller.sol";
import "forge-std/Script.sol";
import "forge-std/StdJson.sol";
import {MerkleTreeHelper} from "test/resources/MerkleTreeHelper/MerkleTreeHelper.sol";
import {console} from "forge-std/console.sol";
/**
 *  source .env && forge script script/DeployLayerZeroTeller.s.sol:DeployLayerZeroTellerScript --with-gas-price 15000000000 --broadcast --verify
 * @dev Optionally can change `--with-gas-price` to something more reasonable
 */
contract DeployLayerZeroTellerScript is Script, ContractNames, ArbitrumSepoliaAddresses, MerkleTreeHelper {
    uint256 public privateKey;

    // Contracts to deploy
    RolesAuthority public rolesAuthority;
    Deployer public deployer;
    LayerZeroTeller public layerZeroTeller;
    address internal weth = 0x74c9E260c76E40778A2945059dc46221A5fea092;
    address internal boringVault; 
    address internal accountant;
    address internal lzEndPoint = 0x6EDCE65403992e310A62460808c4b910D972f10f;
    uint8 public constant MINTER_ROLE = 2;
    uint8 public constant BURNER_ROLE = 3;

    function setUp() external {
        privateKey = vm.envUint("PRIVATE_KEY");
        vm.createSelectFork("arbitrumsepolia");
        setSourceChainName(arbitrumsepolia);
        deployer = Deployer(getAddress(sourceChain, "deployerAddress"));
        boringVault = deployer.getAddress(sUsdaiVaultName);
        accountant = deployer.getAddress(sUsdaiVaultAccountantName);
        rolesAuthority = RolesAuthority(deployer.getAddress(sUsdaiVaultRolesAuthorityName));
    }

    function run() external {
        bytes memory creationCode;
        bytes memory constructorArgs;
        vm.startBroadcast(privateKey);
        uint256 verifyAddresses = 0; // 1 to verify SuperUSD addresses, 2 to verify sSuperUSD addresses, 0 for neither
        // note these addresses will be different because weth is different

        creationCode = type(LayerZeroTeller).creationCode;
        constructorArgs = abi.encode(dev1Address, boringVault, accountant, weth, lzEndPoint, dev1Address, address(0));
        layerZeroTeller = LayerZeroTeller(
            deployer.deployContract(sUsdaiLayerZeroTellerName, creationCode, constructorArgs, 0)
        );
        if(verifyAddresses == 1) {
            if(address(layerZeroTeller) != address(0x91c6Ea9Cdb919523Fd4B3027db90EeB0A9f9D66C)) revert ("incorrect deployed address - SuperUSD LayerZeroTeller");
        } else if(verifyAddresses == 2) {
            if(address(layerZeroTeller) != address(0x1D43214f63EcDf8C3C0f9c22540cb158ADAb3cE8)) revert ("incorrect deployed address - sSuperUSD LayerZeroTeller");
        }
        layerZeroTeller.setAuthority(rolesAuthority);
        rolesAuthority.setUserRole(address(layerZeroTeller), MINTER_ROLE, true);
        rolesAuthority.setUserRole(address(layerZeroTeller), BURNER_ROLE, true);
        layerZeroTeller.setChainGasLimit(layerZeroMinatoEndpointId, 1000000);

        vm.stopBroadcast();
    }
}
