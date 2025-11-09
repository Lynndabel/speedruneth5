# 🔑 Deploy Using Your Private Key

## Method 1: Direct Private Key (Recommended for Testing)

### Step 1: Create .env file
```bash
cd ~/speedrun/challenge-over-collateralized-lending/packages/hardhat
nano .env
```

### Step 2: Add your private key
```bash
# Paste this into the .env file:
__RUNTIME_DEPLOYER_PRIVATE_KEY=0xYOUR_PRIVATE_KEY_HERE
ALCHEMY_API_KEY=oKxs-03sij-U_N0iOlrSsZFr29-IqbuF
ETHERSCAN_V2_API_KEY=DNXJA8RX2Q3VZ4URQIWP7Z68CJXQZSC6AW
```

**Replace `0xYOUR_PRIVATE_KEY_HERE` with your actual private key!**

### Step 3: Deploy to Sepolia
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn deploy --network sepolia
```

---

## Method 2: Using Scaffold-ETH's Encrypted Storage

### Step 1: Import your private key (encrypted)
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn account:import
```

This will:
1. Ask for your private key
2. Ask for a password to encrypt it
3. Store it encrypted in `.env`

### Step 2: Deploy
```bash
yarn deploy --network sepolia
```

---

## 🌐 Available Networks

You can deploy to any of these testnets:

### Ethereum Testnets
```bash
yarn deploy --network sepolia
```

### Optimism Testnets
```bash
yarn deploy --network optimismSepolia
```

### Arbitrum Testnets
```bash
yarn deploy --network arbitrumSepolia
```

### Base Testnets
```bash
yarn deploy --network baseSepolia
```

### Polygon Testnets
```bash
yarn deploy --network polygonAmoy
```

---

## ⚠️ IMPORTANT Security Notes

### ✅ DO:
- Use a **testnet wallet** with only testnet ETH
- Keep your private key **secret**
- Add `.env` to `.gitignore` (already done)
- Use Method 2 (encrypted) for better security

### ❌ DON'T:
- **NEVER** use a wallet with real mainnet funds
- **NEVER** commit `.env` to git
- **NEVER** share your private key

---

## 📋 Quick Start Commands

### 1. Get your private key from MetaMask:
- Open MetaMask
- Click the 3 dots → Account Details → Show Private Key
- Enter password and copy

### 2. Get testnet ETH:
**Sepolia Faucet:**
- https://sepoliafaucet.com/
- https://www.alchemy.com/faucets/ethereum-sepolia

**Optimism Sepolia:**
- https://app.optimism.io/faucet

### 3. Create .env file:
```bash
cd ~/speedrun/challenge-over-collateralized-lending/packages/hardhat
cat > .env << 'EOF'
__RUNTIME_DEPLOYER_PRIVATE_KEY=0xYOUR_PRIVATE_KEY_HERE
ALCHEMY_API_KEY=oKxs-03sij-U_N0iOlrSsZFr29-IqbuF
ETHERSCAN_V2_API_KEY=DNXJA8RX2Q3VZ4URQIWP7Z68CJXQZSC6AW
EOF
```

### 4. Deploy:
```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn deploy --network sepolia
```

### 5. Verify contracts:
```bash
yarn verify --network sepolia
```

---

## 🔍 Check Your Deployment

After deploying, you'll see output like:
```
deploying "Corn" (tx: 0x...)
deployed at 0x... with 633555 gas

deploying "CornDEX" (tx: 0x...)
deployed at 0x... with 1082529 gas

deploying "Lending" (tx: 0x...)
deployed at 0x... with 964748 gas
```

Copy the **Lending contract address** and view it on:
- **Sepolia:** https://sepolia.etherscan.io/address/YOUR_ADDRESS
- **Optimism Sepolia:** https://sepolia-optimism.etherscan.io/address/YOUR_ADDRESS

---

## 💡 Pro Tips

1. **Check your balance first:**
   ```bash
   # After creating .env, check if you have funds
   yarn account
   ```

2. **Estimate gas before deploying:**
   - Deployment costs ~0.003-0.005 ETH on testnets
   - Make sure you have at least 0.01 ETH

3. **If deployment fails:**
   - Check you have enough testnet ETH
   - Verify your private key is correct (starts with 0x)
   - Check network is not congested

4. **Update frontend network:**
   Edit `packages/nextjs/scaffold.config.ts`:
   ```typescript
   targetNetwork: chains.sepolia
   ```

---

## 🎯 Complete Deployment Checklist

- [ ] Get testnet ETH from faucet
- [ ] Create `.env` file with private key
- [ ] Deploy contracts: `yarn deploy --network sepolia`
- [ ] Verify contracts: `yarn verify --network sepolia`
- [ ] Update frontend network in `scaffold.config.ts`
- [ ] Deploy frontend: `yarn vercel --prod`
- [ ] Submit to SpeedRunEthereum.com

---

## 🆘 Troubleshooting

### "Insufficient funds"
- Get more testnet ETH from faucets

### "Invalid private key"
- Make sure it starts with `0x`
- Check for extra spaces or quotes

### "Network not found"
- Check spelling: `sepolia` not `Sepolia`
- Available networks listed in `hardhat.config.ts`

### "Cannot find module dotenv"
- Run: `cd packages/hardhat && yarn install`
