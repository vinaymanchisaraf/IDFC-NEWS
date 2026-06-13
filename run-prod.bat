@echo off
echo ===================================================
echo   IDFC First Bank Fullstack - Production Runner
echo ===================================================
echo.

echo Checking for existing processes on port 5000...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :5000 ^| findstr LISTENING 2^>nul') do (
    echo Killing existing process %%a occupying port 5000...
    taskkill /f /pid %%a >nul 2>&1
)

echo.
echo [1/2] Installing dependencies and building frontend assets...
call npm run build

echo.
echo [2/2] Starting unified server on port 5000...
echo The app will be served at: http://localhost:5000
echo.
npm start
pause
