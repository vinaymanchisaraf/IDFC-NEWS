@echo off
echo ===================================================
echo   IDFC News - Push to GitHub
echo ===================================================
echo.

cd /d "C:\Users\vinay\Downloads\Unext-main\Unext-main"

echo [1/6] Initializing git repository...
git init
echo.

echo [2/6] Adding all files...
git add .
echo.

echo [3/6] Creating first commit...
git commit -m "first commit"
echo.

echo [4/6] Setting branch to main...
git branch -M main
echo.

echo [5/6] Adding GitHub remote...
git remote remove origin 2>nul
git remote add origin https://github.com/vinaymanchisaraf/IDFC-NEWS.git
echo.

echo [6/6] Pushing to GitHub...
echo.
echo NOTE: If asked for a password, use your GitHub Personal Access Token
echo Get it from: https://github.com/settings/tokens
echo.
git push -u origin main

echo.
echo ===================================================
echo   Done! Check https://github.com/vinaymanchisaraf/IDFC-NEWS
echo ===================================================
echo.
pause
