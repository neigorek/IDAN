// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/IdanToken.sol";

contract MyTokenTest is Test {
    IdanToken token;
    address owner = address(0xABCD);
    address user1 = address(0x123);
    address user2 = address(0x456);

    function setUp() public {
        token = new IdanToken(owner);
    }

    function testInitialSupplyAndOwner() public view {
        uint256 expectedSupply = 136_000_000 * 10 ** token.decimals();
        assertEq(token.totalSupply(), expectedSupply, "total supply mismatch");
        assertEq(token.balanceOf(owner), expectedSupply, "owner balance mismatch");
        assertEq(token.decimals(), 12, "decimals should be 12");
    }

    function testMintByOwner() public {
        uint256 amount = 1_000 * 10 ** token.decimals();

        vm.prank(owner);
        token.mint(user1, amount);

        assertEq(token.balanceOf(user1), amount, "minted balance mismatch");
        assertEq(token.totalSupply(), 136_000_000 * 10 ** token.decimals() + amount);
    }

    function testMintByNonOwnerFails() public {
        vm.prank(user1);
        vm.expectRevert();
        token.mint(user2, 1000);
    }

    function testBurnByOwner() public {
        uint256 burnAmount = 5_000 * 10 ** token.decimals();
        uint256 startBalance = token.balanceOf(owner);
        uint256 startSupply = token.totalSupply();

        vm.prank(owner);
        token.burn(burnAmount);

        assertEq(token.balanceOf(owner), startBalance - burnAmount, "balance after burn mismatch");
        assertEq(token.totalSupply(), startSupply - burnAmount, "supply after burn mismatch");
    }

    function testBurnWithoutTokensFails() public {
        vm.prank(user1);
        vm.expectRevert();
        token.burn(1_000);
    }

    function testOwnershipTransfer() public {
        vm.prank(owner);
        token.transferOwnership(user1);

        assertEq(token.owner(), user1, "ownership not transferred");

        vm.prank(owner);
        vm.expectRevert();
        token.mint(user2, 1_000);

        vm.prank(user1);
        token.mint(user2, 1_000);
        assertEq(token.balanceOf(user2), 1_000);
    }
}