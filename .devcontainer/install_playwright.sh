#!/bin/sh

# Playwright installer script

log_step() {
    echo "[install_playwright] $1"
}

set -e

log_step "Installing Playwright globally..."
npm install -g @playwright/test

log_step "Installing Playwright browsers..."
npx playwright install

log_step "Installing Playwright system dependencies..."
npx playwright install-deps

log_step "Installing Chromium for Playwright..."
npx playwright install chromium

log_step "Verifying installations..."
npx playwright --version
npm list -g --depth=0

log_step "Playwright installation completed!"