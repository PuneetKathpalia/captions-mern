@echo off
echo ============================================
echo  Captioning Platform - Quick Start
echo ============================================
echo.

echo [1/4] Checking Python installation...
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found!
    echo Please install Python 3.8+ from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    pause
    exit /b 1
)
python --version
echo.

echo [2/4] Installing Python dependencies...
cd server\python
pip install -q faster-whisper pydub
if errorlevel 1 (
    echo WARNING: Python package installation failed
    echo You may need to run: pip install faster-whisper pydub
)
cd ..\..
echo.

echo [3/4] Starting Backend Server (Port 5000)...
start "Backend Server" cmd /k "cd server && npm run dev"
timeout /t 3 /nobreak >nul
echo.

echo [4/4] Starting Frontend (Port 5173)...
start "Frontend Server" cmd /k "cd client && npm run dev"
echo.

echo ============================================
echo  Servers Starting...
echo ============================================
echo.
echo Backend:  http://localhost:5000
echo Frontend: http://localhost:5173
echo.
echo Two terminal windows will open.
echo Press Ctrl+C in each window to stop servers.
echo.
echo IMPORTANT NEXT STEPS:
echo 1. Update server/.env with your MongoDB URI
echo 2. Open http://localhost:5173 in your browser
echo 3. Register a new account
echo 4. Test audio upload feature
echo.
pause
