#!/bin/bash

echo "🚀 Preparing to push to GitHub..."
echo ""

# Check if .env is properly ignored
if git check-ignore packages/hardhat/.env > /dev/null 2>&1; then
    echo "✅ .env file is properly ignored"
else
    echo "⚠️  WARNING: .env might not be ignored!"
    exit 1
fi

echo ""
echo "📋 Files to be committed:"
git status --short

echo ""
echo "🔍 Verifying no sensitive files..."
if git status --porcelain | grep -q "\.env"; then
    echo "❌ ERROR: .env file would be committed!"
    exit 1
fi

echo "✅ No sensitive files detected"
echo ""
echo "Ready to push! Run these commands:"
echo ""
echo "  git add ."
echo "  git commit -m 'Complete over-collateralized lending challenge'"
echo "  git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git"
echo "  git push -u origin main"
echo ""
