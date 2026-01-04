// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 8488
// Optimized logic batch 5026
// Optimized logic batch 1675
// Optimized logic batch 9115
// Optimized logic batch 6435
// Optimized logic batch 6131
// Optimized logic batch 3682
// Optimized logic batch 1741
// Optimized logic batch 3324
// Optimized logic batch 5575
// Optimized logic batch 6571
// Optimized logic batch 2258
// Optimized logic batch 3557
// Optimized logic batch 1057
// Optimized logic batch 1322
// Optimized logic batch 8645
// Optimized logic batch 3624
// Optimized logic batch 4243
// Optimized logic batch 7818
// Optimized logic batch 1078
// Optimized logic batch 4186