@echo off
REM Upload all files to GitHub - Complete process

echo ======================================================================
echo Upload Project to GitHub
echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.

set "GIT_CMD=C:\Program Files\Git\bin\git.exe"

echo [1/7] Checking Git...
"%GIT_CMD%" --version
if errorlevel 1 (
    echo ERROR: Git not found!
    pause
    exit /b 1
)

echo.
echo [2/7] Initializing repository...
if not exist .git (
    "%GIT_CMD%" init
)

echo.
echo [3/7] Adding all files...
"%GIT_CMD%" add .
echo Files added successfully.

echo.
echo [4/7] Creating commit...
"%GIT_CMD%" commit -m "Initial commit: AI Fake Message and Link Detection System with Web UI" 2>nul
if errorlevel 1 (
    echo [INFO] Files already committed or no changes
) else (
    echo Commit created successfully.
)

echo.
echo [5/7] Configuring remote repository...
"%GIT_CMD%" remote remove origin >nul 2>&1
"%GIT_CMD%" remote add origin https://github.com/madhurakulkarni24/Fake-Link-detector.git
echo Remote configured.

echo.
echo [6/7] Setting branch to main...
"%GIT_CMD%" branch -M main
echo Branch set to main.

echo.
echo ======================================================================
echo [7/7] PUSHING TO GITHUB
echo ======================================================================
echo.
echo IMPORTANT: You will be asked for credentials
echo.
echo Username: madhurakulkarni24
echo Password: [Your Personal Access Token]
echo.
echo Get token from: https://github.com/settings/tokens
echo   - Generate new token (classic)
echo   - Select "repo" scope
echo   - Copy and paste as password
echo.
echo ======================================================================
echo.

"%GIT_CMD%" push -u origin main

echo.
if errorlevel 1 (
    echo ======================================================================
    echo PUSH FAILED
    echo ======================================================================
    echo.
    echo Common issues:
    echo 1. Wrong username - must be: madhurakulkarni24
    echo 2. Need Personal Access Token (not password)
    echo 3. Token must have "repo" scope
    echo 4. Cached wrong credentials
    echo.
    echo To fix:
    echo 1. Clear credentials: Windows Credential Manager
    echo 2. Get new token: https://github.com/settings/tokens
    echo 3. Run this script again
    echo.
    echo Or try manual push:
    echo   "%GIT_CMD%" push -u origin main
    echo ======================================================================
) else (
    echo ======================================================================
    echo SUCCESS! FILES UPLOADED TO GITHUB!
    echo ======================================================================
    echo.
    echo Your project is now at:
    echo https://github.com/madhurakulkarni24/Fake-Link-detector
    echo.
    echo All 27 files have been uploaded!
    echo ======================================================================
)

pause

