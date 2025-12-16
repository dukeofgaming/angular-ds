#!/bin/sh

# Node.js installer script
# Environment variables: NODE_VERSION, NVM_VERSION

# Set defaults
NODE_VERSION=${NODE_VERSION:-24.11}
NVM_VERSION=${NVM_VERSION:-v0.40.1}

log_step() {
    echo "[install_node] $1"
}

set -e

log_step "Installing Node.js ${NODE_VERSION} via nvm ${NVM_VERSION}"

# Install curl if not present
apt-get update
apt-get install -y curl

# Download and install nvm
log_step "Installing nvm..."
curl -o- "https://raw.githubusercontent.com/nvm-sh/nvm/${NVM_VERSION}/install.sh" | bash

# Source nvm in current shell
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Install Node.js
log_step "Installing Node.js ${NODE_VERSION}..."
nvm install "${NODE_VERSION}"
nvm use "${NODE_VERSION}"
nvm alias default "${NODE_VERSION}"

# Create global symlinks for Node.js binaries
log_step "Creating global symlinks..."
NODE_PATH=$(nvm which current)
NODE_DIR=$(dirname "$NODE_PATH")

ln -sf "$NODE_PATH" /usr/local/bin/node
ln -sf "$NODE_DIR/npm" /usr/local/bin/npm
ln -sf "$NODE_DIR/npx" /usr/local/bin/npx
ln -sf "$NODE_DIR/yarn" /usr/local/bin/yarn

# Verify Node.js installation
log_step "Verifying installation..."
node -v
npm -v

# Enable and verify Yarn via corepack
log_step "Enabling Yarn..."
corepack enable yarn
yarn -v

log_step "Node.js installation completed!"
