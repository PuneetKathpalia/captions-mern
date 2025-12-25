#!/bin/bash
# Captioning Platform Setup Script for Linux/Mac

echo ""
echo "========================================"
echo "Captioning Platform - Setup"
echo "========================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed. Please install Node.js 18+ from https://nodejs.org/"
    exit 1
fi
echo "[OK] Node.js is installed: $(node --version)"

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed. Please install Python 3.9+ from https://www.python.org/"
    exit 1
fi
echo "[OK] Python is installed: $(python3 --version)"

echo ""
echo "Installing Backend Dependencies..."
cd server
npm install || { echo "ERROR: Failed to install backend dependencies"; exit 1; }
echo "[OK] Backend dependencies installed"
cd ..

echo ""
echo "Installing Python Dependencies..."
cd server/python
pip install -r requirements.txt
echo "[OK] Python dependencies installation attempted"
cd ../..

echo ""
echo "Installing Frontend Dependencies..."
cd client
npm install || { echo "ERROR: Failed to install frontend dependencies"; exit 1; }
echo "[OK] Frontend dependencies installed"
cd ..

echo ""
echo "========================================"
echo "Setup Complete!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Update server/.env with your MongoDB URI"
echo "2. Run: npm run dev:server (in one terminal)"
echo "3. Run: npm run dev:client (in another terminal)"
echo ""
echo "For detailed setup instructions, see README.md"
echo ""
