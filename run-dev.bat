@echo off
echo ===================================================
echo   IDFC First Bank Fullstack - Development Runner
echo ===================================================
echo.

echo Checking for existing processes on port 5000...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :5000 ^| findstr LISTENING 2^>nul') do (
    echo Killing existing process %%a occupying port 5000...
    taskkill /f /pid %%a >nul 2>&1
)

echo Checking for existing processes on port 5173...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :5173 ^| findstr LISTENING 2^>nul') do (
    echo Killing existing process %%a occupying port 5173...
    taskkill /f /pid %%a >nul 2>&1
)

echo.
echo [1/3] Installing frontend dependencies...
cd frontend
call npm install
cd ..

echo.
echo [2/3] Installing backend dependencies...
cd backend
call npm install
cd ..

echo.
echo [3/3] Starting backend and frontend in parallel...
echo.
echo - Starting Backend Server (Port 5000)...
start "IDFC Backend" cmd /k "npm start"

echo - Starting Frontend Dev Server (Port 5173)...
start "IDFC Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ===================================================
echo   Done! Both servers are starting in separate windows.
echo   - Backend API: http://localhost:5000
echo   - Frontend: http://localhost:5173
echo ===================================================
echo.
pause
