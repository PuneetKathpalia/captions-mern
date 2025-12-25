#!/bin/bash
# Video Captioning System - Startup Script
# Place this in your project root and run: bash START.sh

echo "🚀 Video Captioning System - Startup Script"
echo "==========================================="
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install Node.js first."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm not found. Please install npm first."
    exit 1
fi

echo "✅ Node.js version: $(node -v)"
echo "✅ npm version: $(npm -v)"
echo ""

# Check if uploads directory exists
if [ ! -d "server/uploads" ]; then
    echo "📁 Creating uploads directory..."
    mkdir -p server/uploads
fi

# Install backend dependencies
echo "📦 Installing backend dependencies..."
cd server
npm install > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✅ Backend dependencies installed"
else
    echo "❌ Failed to install backend dependencies"
    exit 1
fi
cd ..

# Install frontend dependencies
echo "📦 Installing frontend dependencies..."
cd client
npm install > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "✅ Frontend dependencies installed"
else
    echo "❌ Failed to install frontend dependencies"
    exit 1
fi
cd ..

echo ""
echo "✅ Everything is ready!"
echo ""
echo "📝 Start the application with:"
echo "   npm run dev"
echo ""
echo "🌐 Then open your browser:"
echo "   http://localhost:5173"
echo ""
echo "📚 Documentation:"
echo "   - DOCUMENTATION_INDEX.md (read this first!)"
echo "   - QUICK_TEST.md (demo walkthrough)"
echo "   - README_FINAL.md (complete overview)"
echo ""
