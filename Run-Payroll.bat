@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo   LGU Payroll Management System Launcher
echo ==========================================
echo.

:: Check for Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed or not in your PATH.
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b
)

:: Check if node_modules exists
if not exist "node_modules\" (
    echo [!] node_modules not found. Installing dependencies...
    echo This may take a minute...
    call npm install
    if %errorlevel% neq 0 (
        echo [ERROR] Failed to install dependencies.
        pause
        exit /b
    )
)

:: Start the server in a new window
echo [INFO] Starting the server...
:: Using cmd /k so the window stays open if there's an error
start "Payroll System Server" cmd /k "node app.js"

:: Wait for server to start and create the port file
echo [INFO] Waiting for system to initialize...
timeout /t 5 /nobreak >nul

:: Read the port from server_port.txt
set /p PORT=<server_port.txt
if "%PORT%"=="" set PORT=3000

:: Open the browser
echo [INFO] Opening system in your browser (Port: %PORT%)...
start http://127.0.0.1:%PORT%

echo.
echo ------------------------------------------
echo System is now running on port %PORT%! 
echo.
echo IMPORTANT: If you see "can't reach this page" in your browser:
echo 1. Check the OTHER black window (Payroll System Server) for errors.
echo 2. If it says "database disk image is malformed", the system will 
echo    automatically try to fix it by starting a fresh database.
echo 3. Try refreshing the browser page manually.
echo ------------------------------------------
echo.
pause
