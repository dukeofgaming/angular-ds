#!/bin/sh

# TypeScript installer script

log_step() {
    echo "[install_typescript] $1"
}

set -e

# Ensure we can find npm and related tools
export PATH="/usr/local/bin:$PATH"

# Source nvm environment like in the Node.js script
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

log_step "Installing TypeScript globally..."
npm install -g typescript

log_step "Creating global symlink for tsc..."
# Find the current node directory
NODE_PATH=$(nvm which current)
NODE_DIR=$(dirname "$NODE_PATH")
# Create symlink for tsc
ln -sf "$NODE_DIR/tsc" /usr/local/bin/tsc

log_step "Verifying TypeScript installation..."
tsc --version

log_step "TypeScript installation completed!"