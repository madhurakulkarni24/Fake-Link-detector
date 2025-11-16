@echo off
REM Simple upload script for GitHub
echo ======================================================================
echo Upload to GitHub: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.

REM Check Git
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git not installed!
    echo Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo Git found. Starting upload...
echo.

git init
git add .
git commit -m "Initial commit: AI Fake Detection System"
git remote remove origin >nul 2>&1
git remote add origin https://github.com/madhurakulkarni24/Fake-Link-detector.git
git branch -M main

echo.
echo Pushing to GitHub...
echo You will be asked for username and password.
echo Username: madhurakulkarni24
echo Password: Use Personal Access Token from https://github.com/settings/tokens
echo.

git push -u origin main

if errorlevel 1 (
    echo.
    echo Upload failed. Check authentication or try again.
) else (
    echo.
    echo SUCCESS! Files uploaded to GitHub!
    echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
)

pause

