// Ihor Danylov	IDAN	IDAN	12	136000000	
pragma solidity ^0.8.3;

import {ERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "../lib/openzeppelin-contracts/contracts/access/Ownable.sol";

contract IdanToken is ERC20, Ownable {
    
    uint8 private constant DECIMALS = 12;

    constructor(address _owner) ERC20("IdanToken", "IDAN") Ownable(_owner) {
        _mint(_owner, 136000000 * 10 ** decimals());
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function decimals() public pure override returns (uint8) {
        return DECIMALS;
    }

    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }

}