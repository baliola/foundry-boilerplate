// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../src/AuditContract.sol";

contract DeployAudit is Script {
    function run() external {
        // Get the private key from environment
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        // Start broadcasting transactions
        vm.startBroadcast(deployerPrivateKey);

        // Deploy the contract
        AuditContract audit = new AuditContract();

        // Stop broadcasting
        vm.stopBroadcast();

        // Log the deployed address
        console.log("AuditContract deployed to:", address(audit));
    }
}
