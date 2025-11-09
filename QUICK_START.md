# Quick Start Guide

## 🚀 Run the Project

### Terminal 1 - Start Local Blockchain
```bash
cd challenge-over-collateralized-lending
yarn chain
```

### Terminal 2 - Deploy Contracts
```bash
cd challenge-over-collateralized-lending
yarn deploy --reset
```

### Terminal 3 - Start Frontend
```bash
cd challenge-over-collateralized-lending
yarn start
```

Then open: **http://localhost:3000**

## 🧪 Testing Commands

### Run Market Simulation
```bash
cd challenge-over-collateralized-lending
yarn simulate
```

### Redeploy After Changes
```bash
yarn deploy --reset
```

## 🌐 Deploy to Testnet

### 1. Setup
```bash
# Generate deployer wallet
yarn generate

# Check balance
yarn account
```

### 2. Get Testnet ETH
- Fund your deployer address from a faucet
- Sepolia: https://sepoliafaucet.com/
- Optimism Sepolia: https://app.optimism.io/faucet

### 3. Deploy
```bash
# Deploy to Sepolia
yarn deploy --network sepolia

# OR deploy to Optimism Sepolia
yarn deploy --network optimismSepolia
```

### 4. Verify Contracts
```bash
yarn verify --network sepolia
# or
yarn verify --network optimismSepolia
```

### 5. Deploy Frontend
```bash
# Login to Vercel (first time only)
yarn vercel:login

# Deploy to preview
yarn vercel

# Deploy to production
yarn vercel --prod
```

## 📝 Configuration Files

- **Hardhat Network**: `packages/hardhat/hardhat.config.ts`
- **Frontend Network**: `packages/nextjs/scaffold.config.ts`
- **Contracts**: `packages/hardhat/contracts/Lending.sol`

## 🎯 Key Features Implemented

✅ Add/Withdraw Collateral (ETH)
✅ Borrow CORN (up to 83% of collateral value)
✅ Repay CORN debt
✅ Liquidate unsafe positions (< 120% collateralization)
✅ 10% liquidation reward
✅ Position safety validation

## 💡 Tips

- Use the faucet button in the UI to get test ETH
- Adjust CORN price with +/- buttons to test liquidations
- Open private browser tab to simulate multiple users
- Always approve CORN spending before repaying loans
