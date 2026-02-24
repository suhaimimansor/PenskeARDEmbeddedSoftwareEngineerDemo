#!/usr/bin/env bash
# Setup script for Fleet Vehicle Diagnostics & Telematics Platform
# Usage: ./scripts/setup.sh

set -euo pipefail

echo "=============================================="
echo " ARD Fleet Diagnostics - Development Setup"
echo "=============================================="

# Check prerequisites
echo ""
echo "[1/5] Checking prerequisites..."

command -v docker >/dev/null 2>&1 || { echo "ERROR: Docker is required but not installed."; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "ERROR: Python 3 is required but not installed."; exit 1; }
command -v cmake >/dev/null 2>&1 || { echo "WARNING: CMake is not installed. Required for vehicle-simulator."; }
command -v node >/dev/null 2>&1 || { echo "WARNING: Node.js is not installed. Required for dashboard."; }

echo "Prerequisites check complete."

# Setup Python virtual environments
echo ""
echo "[2/5] Setting up Edge Gateway Python environment..."
if [ -d "edge-gateway" ]; then
    cd edge-gateway
    python3 -m venv venv 2>/dev/null || echo "WARNING: Could not create venv for edge-gateway"
    if [ -f "venv/bin/activate" ]; then
        source venv/bin/activate
        pip install -r requirements.txt
        deactivate
    fi
    cd ..
fi

echo ""
echo "[3/5] Setting up Backend Python environment..."
if [ -d "backend" ]; then
    cd backend
    python3 -m venv venv 2>/dev/null || echo "WARNING: Could not create venv for backend"
    if [ -f "venv/bin/activate" ]; then
        source venv/bin/activate
        pip install -r requirements.txt
        deactivate
    fi
    cd ..
fi

# Build vehicle simulator
echo ""
echo "[4/5] Building Vehicle Simulator..."
if [ -d "vehicle-simulator" ] && command -v cmake >/dev/null 2>&1; then
    cd vehicle-simulator
    mkdir -p build && cd build
    cmake .. && make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu)
    cd ../..
else
    echo "Skipping vehicle simulator build."
fi

# Setup dashboard
echo ""
echo "[5/5] Setting up Dashboard..."
if [ -d "dashboard" ] && command -v node >/dev/null 2>&1; then
    cd dashboard
    npm install
    cd ..
else
    echo "Skipping dashboard setup."
fi

echo ""
echo "=============================================="
echo " Setup complete!"
echo "=============================================="
echo ""
echo "Next steps:"
echo "  docker-compose up -d     # Start all services"
echo "  open http://localhost:3000  # Open dashboard"
