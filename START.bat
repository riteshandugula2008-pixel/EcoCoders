@echo off
echo.
echo  PriceCompare - Starting server...
echo.
cd /d "%~dp0"

where node >nul 2>&1
if %errorlevel% neq 0 (
    echo  ERROR: Node.js not found. Download from https://nodejs.org
    pause
    exit /b 1
)

if not exist node_modules (
    echo  Installing dependencies...
    npm install
)

echo  Opening http://localhost:3000 in browser...
start http://localhost:3000

node server.js
pause
