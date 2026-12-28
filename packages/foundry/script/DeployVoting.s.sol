//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "../contracts/Voting.sol";
import { HonkVerifier } from "../contracts/Verifier.sol";
import "./DeployHelpers.s.sol";

/**
 * On localhost, the deployer is a test account that is already funded.
 *
 * To deploy to a live network (e.g. `yarn deploy --network sepolia`), create a deployer account
 * with `yarn generate`, fund it, and check its balance with `yarn account`.
 */
contract DeployVoting is ScaffoldETHDeploy {
    function run() external ScaffoldEthDeployerRunner {
        address ownerAddress = 0xbfcC4E201E7Ee03f461F77025c71C3CF73A5c4D5;

        /// Checkpoint 6 //////
        // address verifierAddress = address(0x2); // placeholder
        HonkVerifier verifier = new HonkVerifier();
        address verifierAddress = address(verifier);
        console.logString(
            string.concat("HonkVerifier deployed at: ", vm.toString(verifierAddress))
        );

        /// Checkpoint 2 //////
        // NOTE: In Foundry, library linking is handled automatically.
        // PoseidonT3 and LeanIMT are linked at compile time when Voting.sol imports them.
        // No manual library deployment needed for the Voting contract.

        Voting voting = new Voting(ownerAddress, verifierAddress, "Should we build zk apps?");

        console.logString(string.concat("Voting deployed at: ", vm.toString(address(voting))));
    }
}
