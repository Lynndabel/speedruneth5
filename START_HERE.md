# 🚀 START HERE - Quick Setup Guide

## ✅ Good News!
Your contracts are **already deployed** and working! The deployment was successful:
- ✅ Corn token deployed at: `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- ✅ CornDEX deployed at: `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`
- ✅ Lending deployed at: `0x9fE46736679d2D9a65F0992F2272dE9f3c7fa6e0`
- ✅ MovePrice deployed at: `0xCf7Ed3AccA5a467e9e704C703E8D87F634fB0Fc9`

## 🔧 How to Run (3 Terminals Needed)

### IMPORTANT: Add yarn to PATH first!
In each terminal, run this command first:
```bash
export PATH="$HOME/.local/node_modules/.bin:$PATH"
```

---

### Terminal 1️⃣ - Local Blockchain
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn chain
```
**Wait for**: `Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/`

---

### Terminal 2️⃣ - Deploy Contracts
**ONLY run after Terminal 1 shows the blockchain is running!**
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn deploy --reset
```
**Wait for**: `📝 Updated TypeScript contract definition file`

---

### Terminal 3️⃣ - Start Frontend
**ONLY run after Terminal 2 completes deployment!**
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn start
```
**Wait for**: `Local: http://localhost:3000`

---

## 🌐 Access the App
Open your browser and go to: **http://localhost:3000**

---

## 🎯 Quick Test Steps

1. **Get Test ETH**: Click the faucet button in the UI
2. **Add Collateral**: Deposit some ETH (e.g., 1 ETH)
3. **Borrow CORN**: Borrow up to 83% of your collateral value
4. **Adjust Price**: Use +/- buttons to change CORN price
5. **Test Liquidation**: Make position unsafe and liquidate it

---

## 🐛 Troubleshooting

### If "yarn: command not found"
Run this in your terminal:
```bash
export PATH="$HOME/.local/node_modules/.bin:$PATH"
```

### If deployment fails
Make sure Terminal 1 (blockchain) is running first!

### If frontend won't start
Make sure Terminal 2 (deployment) completed successfully!

### To restart everything
1. Stop all 3 terminals (Ctrl+C)
2. Start Terminal 1 again
3. Wait, then start Terminal 2
4. Wait, then start Terminal 3

---

## 📚 Additional Commands

### Run Market Simulation
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn simulate
```

### Redeploy Contracts
```bash
yarn deploy --reset
```

---

## 🎉 You're Ready!
All the Lending.sol functions are implemented and working:
- ✅ addCollateral / withdrawCollateral
- ✅ borrowCorn / repayCorn
- ✅ liquidate
- ✅ All helper functions

Happy testing! 🌽
