# ✅ READY TO GO!

## Current Status:
- ✅ **Blockchain is RUNNING** on port 8545
- ✅ **Contracts are DEPLOYED** successfully
- ⏳ **Frontend needs to start**

## 🚀 Run This Command Now:

Open a **NEW terminal** and run:

```bash
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn start
```

**Wait for the message**: `▲ Next.js 14.x.x` and `Local: http://localhost:3000`

Then open your browser to: **http://localhost:3000**

---

## 📊 Deployed Contracts:

- **Corn Token**: `0x8A791620dd6260079BF849Dc5567aDC3F2FdC318`
- **CornDEX**: `0x610178dA211FEF7D417bC0e6FeD39F05609AD788`
- **Lending**: `0xB7f8BC63BbcaD18155201308C8f3540b07f84F5e`
- **MovePrice**: `0xA51c1fc2f0D1a1b8494Ed1FE312d7C3a78Ed91C0`

---

## 🎯 What You Can Do:

1. **Add Collateral** - Deposit ETH
2. **Borrow CORN** - Up to 83% of collateral value
3. **Repay Loans** - Pay back borrowed CORN
4. **Liquidate** - Liquidate unsafe positions for 10% reward
5. **Adjust Price** - Use +/- buttons to test liquidations

---

## 🔄 If You Need to Restart:

### Kill the blockchain:
```bash
kill 45575
```

### Start fresh:
```bash
# Terminal 1
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn chain

# Terminal 2 (wait for chain to start)
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn deploy --reset

# Terminal 3 (wait for deploy to finish)
cd ~/speedrun/challenge-over-collateralized-lending
export PATH="$HOME/.local/node_modules/.bin:$PATH"
yarn start
```

---

## 💡 Make PATH Permanent:

Add this to your `~/.bashrc`:
```bash
export PATH="$HOME/.local/node_modules/.bin:$PATH"
```

Then run: `source ~/.bashrc`

You'll never need to type the export command again!
