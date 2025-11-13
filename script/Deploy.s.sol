pragma solidity ^0.8.3;

import {IdanToken} from "../src/IdanToken.sol";
import {Script} from "../lib/forge-std/src/Script.sol";

contract IdanTokenScript is Script {
    function run() public {
        uint pk = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(pk);

        IdanToken token = new IdanToken(msg.sender);

        vm.stopBroadcast();
    }
}