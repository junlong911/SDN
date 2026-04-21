#!/bin/bash
# Setup script for SDN Load Balancer

echo "======================================"
echo "SDN Load Balancer Setup"
echo "======================================"

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root (use sudo)"
    exit 1
fi

# Install system dependencies
echo ""
echo "[1/4] Installing system dependencies..."

apt-get update
apt-get install -y \
    build-essential \
    python3-dev \
    python3-pip \
    mininet \
    openvswitch-switch \
    openvswitch-common

# Install Python dependencies
echo ""
echo "[2/4] Installing Python packages..."

pip3 install \
    ryu \
    networkx \
    pyyaml \
    scapy

# Create necessary directories
echo ""
echo "[3/4] Creating directories..."

mkdir -p logs
mkdir -p results
mkdir -p docs

# Set permissions
echo ""
echo "[4/4] Setting permissions..."

chmod +x topology/*.py
chmod +x scripts/*.py

echo ""
echo "======================================"
echo "Setup completed successfully!"
echo "======================================"
echo ""
echo "To start the system:"
echo ""
echo "  Terminal 1 - Controller:"
echo "    ryu-manager controller/ryu_app.py --verbose"
echo ""
echo "  Terminal 2 - Mininet:"
echo "    sudo python3 topology/custom_topology.py"
echo ""
echo "To run tests:"
echo "    python3 scripts/test_basic.py"
echo "    python3 scripts/test_load_balance.py"
echo ""
