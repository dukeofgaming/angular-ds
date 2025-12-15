#!/bin/sh
# Simple Python installer from source
# Environment variables: PYTHON_VERSION_MAJOR, PYTHON_VERSION_MINOR, PYTHON_VERSION_PATCH

# Set defaults
PYTHON_VERSION_MAJOR=${PYTHON_VERSION_MAJOR:-3}
PYTHON_VERSION_MINOR=${PYTHON_VERSION_MINOR:-13}
PYTHON_VERSION_PATCH=${PYTHON_VERSION_PATCH:-9}
PYTHON_VERSION=${PYTHON_VERSION:-${PYTHON_VERSION_MAJOR}.${PYTHON_VERSION_MINOR}.${PYTHON_VERSION_PATCH}}

# Derived variables
PYTHON_MAJOR_MINOR="${PYTHON_VERSION_MAJOR}.${PYTHON_VERSION_MINOR}"
TARBALL="Python-${PYTHON_VERSION}.tgz"
SRC_DIR="Python-${PYTHON_VERSION}"
DOWNLOAD_URL="https://www.python.org/ftp/python/${PYTHON_VERSION}/${TARBALL}"
PYTHON_BIN="/usr/local/bin/python${PYTHON_MAJOR_MINOR}"
PIP_BIN="/usr/local/bin/pip${PYTHON_MAJOR_MINOR}"

log_step() {
    echo "[install_python] $1"
}

set -eu

log_step "Installing Python ${PYTHON_VERSION} from source"

log_step "Installing dependencies..."
apt-get update
apt-get install -y wget build-essential libssl-dev libffi-dev zlib1g-dev libsqlite3-dev libreadline-dev

cd /usr/src

log_step "Downloading Python ${PYTHON_VERSION}..."
wget "$DOWNLOAD_URL"

log_step "Extracting source..."
tar xzf "$TARBALL"
cd "$SRC_DIR"

log_step "Configuring..."
./configure

log_step "Building..."
# Use nproc if available, otherwise default to 2 jobs
JOBS=$(nproc 2>/dev/null || echo 2)
make -j"$JOBS"

log_step "Installing..."
make altinstall

log_step "Creating symlinks..."
ln -sf "$PYTHON_BIN" /usr/local/bin/python3
ln -sf "$PYTHON_BIN" /usr/local/bin/python
ln -sf "$PIP_BIN" /usr/local/bin/pip3
ln -sf "$PIP_BIN" /usr/local/bin/pip

log_step "Cleaning up..."
cd /usr/src
rm -f "$TARBALL"
rm -rf "$SRC_DIR"
apt-get clean
rm -rf /var/lib/apt/lists/*

log_step "Installation completed!"
python --version
pip --version
