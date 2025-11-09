# 🌽 Over-Collateralized Lending Platform

A decentralized lending protocol built with Scaffold-ETH 2 that allows users to borrow CORN tokens against ETH collateral.

## 🚀 Live Deployment

- **Network:** Sepolia Testnet
- **Frontend:** https://lending-platform-ma07urbl8-ebeleokolos-projects.vercel.app
- **Lending Contract:** [0xa857aA9787b28de2c75a03D96eb088AfAbB55309](https://sepolia.etherscan.io/address/0xa857aA9787b28de2c75a03D96eb088AfAbB55309)

## 📋 Deployed Contracts

| Contract | Address | Etherscan |
|----------|---------|-----------|
| Lending | `0xa857aA9787b28de2c75a03D96eb088AfAbB55309` | [View](https://sepolia.etherscan.io/address/0xa857aA9787b28de2c75a03D96eb088AfAbB55309) |
| Corn (ERC20) | `0xfb4710319db559a9010Ad55513550257BE865e84` | [View](https://sepolia.etherscan.io/address/0xfb4710319db559a9010Ad55513550257BE865e84) |
| CornDEX | `0xaf4736dcB334D438993205839B10C7653654ea81` | [View](https://sepolia.etherscan.io/address/0xaf4736dcB334D438993205839B10C7653654ea81) |
| MovePrice | `0xB674edD906Feb65AC0098575Fd58bfDa47d58f47` | [View](https://sepolia.etherscan.io/address/0xB674edD906Feb65AC0098575Fd58bfDa47d58f47) |

## 🎯 Features

- ✅ **Add Collateral** - Deposit ETH as collateral
- ✅ **Borrow CORN** - Borrow up to 83% of collateral value
- ✅ **Repay Loans** - Pay back borrowed CORN
- ✅ **Liquidation** - Liquidate unsafe positions for 10% reward
- ✅ **Price Oracle** - DEX-based price feed for CORN/ETH

## 🔧 Technical Details

- **Collateral Ratio:** 120% (must maintain at least 120% collateralization)
- **Liquidation Reward:** 10% bonus for liquidators
- **Safe Borrowing:** Up to 83.33% of collateral value (100/120)

## 🛠️ Local Development

```bash
# Install dependencies
yarn install

# Start local blockchain
yarn chain

# Deploy contracts
yarn deploy

# Start frontend
yarn start
```

## 📚 Smart Contract Functions

### Core Functions
- `addCollateral()` - Deposit ETH as collateral
- `withdrawCollateral(uint256 amount)` - Withdraw collateral
- `borrowCorn(uint256 amount)` - Borrow CORN tokens
- `repayCorn(uint256 amount)` - Repay borrowed CORN
- `liquidate(address user)` - Liquidate unsafe positions

### View Functions
- `calculateCollateralValue(address user)` - Get collateral value in CORN
- `isLiquidatable(address user)` - Check if position can be liquidated
- `s_userCollateral(address)` - View user's collateral balance
- `s_userBorrowed(address)` - View user's borrowed amount

## 🏗️ Built With

- [Scaffold-ETH 2](https://scaffoldeth.io/)
- [Hardhat](https://hardhat.org/)
- [Next.js](https://nextjs.org/)
- [RainbowKit](https://www.rainbowkit.com/)
- [Wagmi](https://wagmi.sh/)
- [Viem](https://viem.sh/)

## 📝 Challenge

This project was built as part of the [SpeedRunEthereum](https://speedrunethereum.com/) Over-Collateralized Lending Challenge.

## ⚠️ Security Notice

This is a learning project deployed on testnet. Do not use in production without proper audits.

## 📄 License

MIT
