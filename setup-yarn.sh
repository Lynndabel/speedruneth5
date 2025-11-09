#!/bin/bash
# Quick setup script to add yarn to your PATH

echo "Adding yarn to PATH..."
export PATH="$HOME/.local/node_modules/.bin:$PATH"

echo "✅ Yarn is now available!"
echo "Yarn version: $(yarn --version)"
echo ""
echo "You can now run:"
echo "  yarn chain    (in terminal 1)"
echo "  yarn deploy --reset   (in terminal 2, after chain starts)"
echo "  yarn start    (in terminal 3, after deploy)"
echo ""
echo "To make this permanent, add this line to your ~/.bashrc:"
echo "  export PATH=\"\$HOME/.local/node_modules/.bin:\$PATH\""
