#!/bin/sh

# Angular CLI installer script

log_step() {
    echo "[install_angular] $1"
}

set -e

# Source nvm environment
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

log_step "Installing Angular CLI globally..."
npm install -g @angular/cli

log_step "Creating global symlink for ng..."
# Find the current node directory and create symlink for ng
NODE_PATH=$(nvm which current)
NODE_DIR=$(dirname "$NODE_PATH")
ln -sf "$NODE_DIR/ng" /usr/local/bin/ng

log_step "Verifying Angular CLI installation..."
ng version

log_step "Angular CLI installation completed!"