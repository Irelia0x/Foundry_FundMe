# 🏦 FundMe - Ethereum Crowdfunding DApp

A decentralized crowdfunding application built with Solidity and Foundry that allows users to fund projects with Ethereum while ensuring minimum contribution amounts through Chainlink price feeds.

## 📋 Table of Contents
- [🏦 FundMe - Ethereum Crowdfunding DApp](#-fundme---ethereum-crowdfunding-dapp)
  - [📋 Table of Contents](#-table-of-contents)
  - [🌟 Overview](#-overview)
  - [🚀 Features](#-features)
    - [Core Functionality](#core-functionality)
    - [Advanced Features](#advanced-features)
  - [🛠 Tech Stack](#-tech-stack)
  - [📁 Project Structure](#-project-structure)
  - [⚡ Installation](#-installation)
    - [Prerequisites](#prerequisites)
    - [Setup](#setup)
  - [🎯 Usage](#-usage)
    - [Funding the Contract](#funding-the-contract)
    - [Withdrawing Funds (Owner Only)](#withdrawing-funds-owner-only)
  - [🧪 Testing](#-testing)
    - [Test Coverage](#test-coverage)
  - [🚀 Deployment](#-deployment)
    - [Local Development](#local-development)
    - [Sepolia Testnet](#sepolia-testnet)
    - [Mainnet (Production)](#mainnet-production)
  - [🔄 Interactions](#-interactions)
    - [Using Interaction Scripts](#using-interaction-scripts)
    - [Manual Interactions](#manual-interactions)
  - [⛽ Gas Optimization](#-gas-optimization)
    - [Storage Optimization](#storage-optimization)
    - [Function Optimization](#function-optimization)
  - [🛡 Security Features](#-security-features)
  - [🔗 Chainlink Integration](#-chainlink-integration)
    - [Supported Networks](#supported-networks)
    - [Price Feed Features](#price-feed-features)
  - [🤝 Contributing](#-contributing)
  - [📄 License](#-license)
  - [🙏 Acknowledgments](#-acknowledgments)
  - [📞 Contact](#-contact)

## 🌟 Overview

FundMe is a smart contract-based crowdfunding platform that:
- Accepts ETH contributions with a $5 minimum requirement
- Uses Chainlink Oracles for real-time ETH/USD price conversion
- Implements secure withdrawal mechanisms for contract owners
- Supports multi-chain deployment with automatic configuration

## 🚀 Features

### Core Functionality
- **Minimum Donation**: $5 USD equivalent in ETH enforced via Chainlink
- **Real-time Price Feeds**: Live ETH/USD conversion using Chainlink Oracles
- **Secure Withdrawals**: Owner-only fund withdrawal with state reset
- **Funder Tracking**: Complete history of contributors and amounts
- **Multi-chain Support**: Deploy to Sepolia, Mainnet, or local networks

### Advanced Features
- **Gas-Efficient Design**: Optimized storage and function patterns
- **Comprehensive Testing**: 100% test coverage with Foundry
- **Automated Scripts**: One-click deployment and interaction scripts
- **Mock Price Feeds**: Local development with simulated Chainlink data
- **Production Ready**: Professional architecture and error handling

## 🛠 Tech Stack

**Smart Contracts:**
- Solidity ^0.8.18
- Chainlink Price Feeds
- Foundry Development Framework

**Testing & Deployment:**
- Foundry (Forge, Cast, Anvil)
- DevOps Tools for automated deployment management
- Multi-network configuration support

## 📁 Project Structure
```
FundMe/
├── src/
│ ├── FundMe.sol # Main crowdfunding contract
│ └── PriceConverter.sol # Library for ETH/USD conversion
├── script/
│ ├── DeployFundme.s.sol # Main deployment script
│ ├── HelperConfig.s.sol # Multi-chain configuration
│ └── interactions.s.sol # Contract interaction scripts
├── test/
│ ├── FundmeTest.t.sol # Core functionality tests
│ └── InteractionsTest.t.sol # Script interaction tests
└── lib/
  └── foundry-devops/ # Deployment automation tools
```

## ⚡ Installation

### Prerequisites
- Foundry ([Installation Guide](https://book.getfoundry.sh/getting-started/installation))
- Git
- Node.js (for additional tooling)

### Setup
```bash
# Clone the repository
git clone https://github.com/Irelia0x/Foundry_FundMe.git
cd FundMe

# Install dependencies
forge install

# Build the project
forge build
```

## 🎯 Usage

### Funding the Contract
```solidity
// Send ETH to the fund() function
fundMe.fund{value: 0.1 ether}();

// Or use the fallback function
(bool success, ) = address(fundMe).call{value: 0.1 ether}("");
```

### Withdrawing Funds (Owner Only)
```solidity
// Only contract owner can call this
fundMe.withdraw();
```

## 🧪 Testing
Run comprehensive test suite:

```bash
# Run all tests
forge test

# Run with verbose output
forge test -vv

# Run specific test file
forge test --match-path test/FundmeTest.t.sol

# Run tests with gas reporting
forge test --gas-report
```

### Test Coverage
- ✅ Contract deployment and ownership
- ✅ Funding functionality with minimum USD requirement
- ✅ Withdrawal security and access control
- ✅ Price feed integration and conversion
- ✅ Multi-chain configuration
- ✅ Gas optimization verification

## 🚀 Deployment

### Local Development
```bash
# Start local node
anvil

# Deploy to local network
forge script script/DeployFundme.s.sol --broadcast --rpc-url http://localhost:8545
```

### Sepolia Testnet
```bash
# Set environment variables
export SEPOLIA_RPC_URL=your_sepolia_rpc_url
export PRIVATE_KEY=your_private_key

# Deploy to Sepolia
forge script script/DeployFundme.s.sol --broadcast --rpc-url $SEPOLIA_RPC_URL
```

### Mainnet (Production)
```bash
# Deploy to Ethereum Mainnet
forge script script/DeployFundme.s.sol --broadcast --rpc-url $MAINNET_RPC_URL
```

## 🔄 Interactions

### Using Interaction Scripts
```bash
# Fund an existing deployment
forge script script/interactions.s.sol:FundFundMe --broadcast --rpc-url $SEPOLIA_RPC_URL

# Withdraw from existing deployment
forge script script/interactions.s.sol:WithdrawFundMe --broadcast --rpc-url $SEPOLIA_RPC_URL
```

### Manual Interactions
```bash
# Cast examples for direct contract interaction
cast send <CONTRACT_ADDRESS> "fund()" --value 0.1ether --rpc-url $SEPOLIA_RPC_URL --private-key $PRIVATE_KEY

cast call <CONTRACT_ADDRESS> "getVersion()" --rpc-url $SEPOLIA_RPC_URL
```

## ⛽ Gas Optimization
The contract implements several gas optimization techniques:

### Storage Optimization
- `immutable` for owner address
- `constant` for minimum USD value
- Efficient storage packing in structs

### Function Optimization
- `external` visibility for public functions
- Efficient looping in withdrawal process
- Minimal storage operations

## 🛡 Security Features
- **Access Control**: Owner-only withdrawal functionality
- **Input Validation**: Minimum contribution requirements
- **Price Feed Security**: Verified Chainlink oracle data
- **Reentrancy Protection**: Checks-Effects-Interactions pattern
- **Gas Limit Handling**: Proper ETH transfer methods

## 🔗 Chainlink Integration

### Supported Networks
- **Ethereum Mainnet**: `0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419`
- **Sepolia Testnet**: `0x694AA1769357215DE4FAC081bf1f309aDC325306`
- **Local/Anvil**: Mock price feeds for development

### Price Feed Features
- Real-time ETH/USD price data
- 8-decimal precision handling
- Automatic network detection
- Fallback to mock data in local development

## 🤝 Contributing
1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License
This project is licensed under the MIT License - see the `LICENSE` file for details.

## 🙏 Acknowledgments
- [Foundry](https://book.getfoundry.sh/) - Amazing smart contract development framework
- [Chainlink](https://chain.link/) - Reliable oracle services
- [OpenZeppelin](https://www.openzeppelin.com/) - Security patterns and best practices

## 📞 Contact
- Irelia - [GitHub](https://github.com/Irelia0x)

Project Link: https://github.com/Irelia0x/Foundry_FundMe

⭐ Don't forget to star the repository if you found it helpful!