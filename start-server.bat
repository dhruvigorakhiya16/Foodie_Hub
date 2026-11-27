@echo off
title Restaurant Backend Server
echo ========================================
echo   RESTAURANT WEBSITE - Backend Server
echo ========================================
echo.

:: Navigate to project directory
cd /d "%~dp0"

:: Kill any existing node process on port 5000
echo [0/3] Checking for existing server on port 5000...
for /f "tokens=5" %%a in ('netstat -ano ^| find ":5000" ^| find "LISTENING"') do (
    taskkill /f /pid %%a >nul 2>&1
    timeout /t 2 /nobreak >nul
)
echo   Done

:: Run database setup
echo.
echo [1/3] Running database setup...
cd backend
node setup-db.js

:: Start server
echo.
echo [2/3] Starting backend server on port 5000...
echo.
echo ========================================
echo   Server starting at: http://localhost:5000
echo   Open http://localhost:5000/index.html in browser
echo   Press Ctrl+C to stop the server
echo ========================================
echo.
node server.js

pause

