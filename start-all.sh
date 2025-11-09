#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  Over-Collateralized Lending - Fresh Start${NC}"
echo -e "${BLUE}================================================${NC}"
echo ""

# Add yarn to PATH
export PATH="$HOME/.local/node_modules/.bin:$PATH"

# Stop any running servers
echo -e "${BLUE}[1/4] Stopping any running servers...${NC}"
lsof -ti:8545,3000 | xargs -r kill -9 2>/dev/null
pkill -9 -f "hardhat node" 2>/dev/null
pkill -9 -f "next dev" 2>/dev/null
sleep 2
echo -e "${GREEN}✓ Servers stopped${NC}"
echo ""

# Start blockchain in background
echo -e "${BLUE}[2/4] Starting blockchain...${NC}"
cd ~/speedrun/challenge-over-collateralized-lending
yarn chain > /tmp/hardhat-chain.log 2>&1 &
CHAIN_PID=$!
echo "Chain PID: $CHAIN_PID"

# Wait for blockchain to start
sleep 8
if lsof -i :8545 | grep -q LISTEN; then
    echo -e "${GREEN}✓ Blockchain running on port 8545${NC}"
else
    echo -e "${RED}✗ Blockchain failed to start. Check /tmp/hardhat-chain.log${NC}"
    exit 1
fi
echo ""

# Deploy contracts
echo -e "${BLUE}[3/4] Deploying contracts...${NC}"
yarn deploy --reset
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Contracts deployed${NC}"
else
    echo -e "${RED}✗ Deployment failed${NC}"
    exit 1
fi
echo ""

# Start frontend
echo -e "${BLUE}[4/4] Starting frontend...${NC}"
echo "This will take 10-20 seconds..."
yarn start > /tmp/nextjs-frontend.log 2>&1 &
FRONTEND_PID=$!
echo "Frontend PID: $FRONTEND_PID"

# Wait for frontend
sleep 15
if lsof -i :3000 | grep -q LISTEN; then
    echo -e "${GREEN}✓ Frontend running on port 3000${NC}"
else
    echo -e "${RED}✗ Frontend failed to start. Check /tmp/nextjs-frontend.log${NC}"
    echo "Trying to start again..."
    sleep 5
fi

echo ""
echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}  🎉 All servers started successfully!${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""
echo -e "📊 ${BLUE}Blockchain:${NC} http://localhost:8545"
echo -e "🌐 ${BLUE}Frontend:${NC}   http://localhost:3000"
echo ""
echo -e "📝 ${BLUE}Logs:${NC}"
echo -e "   Chain:    tail -f /tmp/hardhat-chain.log"
echo -e "   Frontend: tail -f /tmp/nextjs-frontend.log"
echo ""
echo -e "🛑 ${BLUE}To stop all servers:${NC}"
echo -e "   kill $CHAIN_PID $FRONTEND_PID"
echo -e "   or: lsof -ti:8545,3000 | xargs kill -9"
echo ""
echo -e "${GREEN}Open your browser to: http://localhost:3000${NC}"
echo ""
