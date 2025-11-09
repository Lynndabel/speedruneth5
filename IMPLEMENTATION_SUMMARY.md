# Over-Collateralized Lending Implementation Summary

## ✅ Completed Implementation

All core functions of the Lending.sol contract have been successfully implemented:

### 1. Collateral Management
- **`addCollateral()`**: Accepts ETH deposits and tracks them per user
  - Reverts if no value is sent
  - Updates user's collateral balance
  - Emits CollateralAdded event

- **`withdrawCollateral(uint256 amount)`**: Allows withdrawal of collateral
  - Validates amount is non-zero and available
  - Checks position safety if user has borrowed CORN
  - Transfers ETH back to user
  - Emits CollateralWithdrawn event

### 2. Helper Functions
- **`calculateCollateralValue(address user)`**: Returns collateral value in CORN terms
  - Uses DEX price oracle
  - Handles precision with 1e18 decimals

- **`_calculatePositionRatio(address user)`**: Calculates collateral-to-debt ratio
  - Returns max uint256 if no debt
  - Returns ratio * 1e18 for precision

- **`isLiquidatable(address user)`**: Checks if position can be liquidated
  - Returns true if ratio < 120%
  - Used by liquidation mechanism

- **`_validatePosition(address user)`**: Internal validation
  - Reverts if position is liquidatable
  - Used after state changes

### 3. Borrowing & Repayment
- **`borrowCorn(uint256 borrowAmount)`**: Allows borrowing against collateral
  - Validates amount > 0
  - Updates borrowed balance
  - Validates position stays safe (≥120% collateralization)
  - Transfers CORN to borrower
  - Emits AssetBorrowed event

- **`repayCorn(uint256 repayAmount)`**: Allows debt repayment
  - Validates amount is valid and within debt
  - Reduces borrowed balance
  - Transfers CORN from user to contract
  - Emits AssetRepaid event

### 4. Liquidation Mechanism
- **`liquidate(address user)`**: Liquidates unsafe positions
  - Validates position is liquidatable
  - Checks liquidator has enough CORN
  - Transfers debt from liquidator to contract
  - Clears user's debt
  - Calculates collateral to seize (debt value + 10% reward)
  - Transfers ETH to liquidator
  - Emits Liquidation event

## 🔑 Key Features

1. **120% Collateralization Ratio**: Users must maintain at least 120% collateral value vs borrowed amount
2. **10% Liquidation Reward**: Incentivizes liquidators to keep protocol solvent
3. **Price Oracle Integration**: Uses CornDEX for ETH/CORN price feeds
4. **Safety Checks**: Prevents over-borrowing and unsafe withdrawals

## 🚀 Next Steps

### To Test Locally:

1. **Start the local blockchain** (in terminal 1):
   ```bash
   cd challenge-over-collateralized-lending
   yarn chain
   ```

2. **Deploy contracts** (in terminal 2):
   ```bash
   cd challenge-over-collateralized-lending
   yarn deploy --reset
   ```

3. **Start frontend** (in terminal 3):
   ```bash
   cd challenge-over-collateralized-lending
   yarn start
   ```

4. **Open browser**: Navigate to http://localhost:3000

### Testing Scenarios:

1. **Add Collateral**: Send ETH to the contract
2. **Borrow CORN**: Take out a loan (max ~83% of collateral value in CORN)
3. **Adjust Price**: Use +/- buttons to change CORN price
4. **Test Liquidation**: 
   - Make position liquidatable by increasing CORN price
   - Switch to another account
   - Acquire CORN via DEX swap
   - Liquidate the unsafe position

5. **Run Market Simulation**:
   ```bash
   yarn simulate
   ```

### For Deployment:

1. Edit `packages/hardhat/hardhat.config.ts` - set defaultNetwork
2. Generate deployer: `yarn generate`
3. Fund deployer: `yarn account` (then send ETH)
4. Deploy: `yarn deploy --network sepolia`
5. Update frontend: Edit `packages/nextjs/scaffold.config.ts`
6. Deploy frontend: `yarn vercel`

## 📊 Contract Constants

- **COLLATERAL_RATIO**: 120 (120%)
- **LIQUIDATOR_REWARD**: 10 (10%)

## 🎯 How It Works

1. Users deposit ETH as collateral
2. They can borrow CORN up to ~83% of collateral value (to maintain 120% ratio)
3. If collateral value drops or CORN price rises, position may become liquidatable
4. Liquidators can pay off the debt and receive collateral + 10% reward
5. This keeps the protocol solvent by ensuring loans are always over-collateralized
