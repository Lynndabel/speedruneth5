#!/bin/bash

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  Setup Deployment with Private Key${NC}"
echo -e "${BLUE}================================================${NC}"
echo ""

# Check if .env already exists
if [ -f "packages/hardhat/.env" ]; then
    echo -e "${YELLOW}⚠️  .env file already exists!${NC}"
    read -p "Do you want to overwrite it? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}Aborted.${NC}"
        exit 1
    fi
fi

echo -e "${BLUE}Enter your private key (starts with 0x):${NC}"
read -s PRIVATE_KEY
echo ""

# Validate private key format
if [[ ! $PRIVATE_KEY =~ ^0x[0-9a-fA-F]{64}$ ]]; then
    echo -e "${RED}❌ Invalid private key format!${NC}"
    echo -e "${YELLOW}Private key should start with 0x and be 66 characters long${NC}"
    exit 1
fi

# Create .env file
cat > packages/hardhat/.env << EOF
# Deployment Configuration
__RUNTIME_DEPLOYER_PRIVATE_KEY=$PRIVATE_KEY

# API Keys (using defaults, you can replace with your own)
ALCHEMY_API_KEY=oKxs-03sij-U_N0iOlrSsZFr29-IqbuF
ETHERSCAN_V2_API_KEY=DNXJA8RX2Q3VZ4URQIWP7Z68CJXQZSC6AW
EOF

echo -e "${GREEN}✅ .env file created successfully!${NC}"
echo ""

# Add yarn to PATH
export PATH="$HOME/.local/node_modules/.bin:$PATH"

echo -e "${BLUE}Checking your account balance...${NC}"
yarn account 2>/dev/null || echo -e "${YELLOW}Note: Run 'yarn account' to check balance${NC}"
echo ""

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}  Setup Complete!${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo ""
echo -e "1. ${YELLOW}Get testnet ETH:${NC}"
echo -e "   Sepolia: https://sepoliafaucet.com/"
echo -e "   Optimism Sepolia: https://app.optimism.io/faucet"
echo ""
echo -e "2. ${YELLOW}Deploy to testnet:${NC}"
echo -e "   ${GREEN}export PATH=\"\$HOME/.local/node_modules/.bin:\$PATH\"${NC}"
echo -e "   ${GREEN}yarn deploy --network sepolia${NC}"
echo ""
echo -e "3. ${YELLOW}Verify contracts:${NC}"
echo -e "   ${GREEN}yarn verify --network sepolia${NC}"
echo ""
echo -e "4. ${YELLOW}Deploy frontend:${NC}"
echo -e "   ${GREEN}yarn vercel --prod${NC}"
echo ""
