@echo off
REM Setup Git and Upload to GitHub
REM This script will find Git and upload your project

echo ======================================================================
echo Setup and Upload to GitHub
echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.

REM Try to find Git in common locations
set GIT_PATH=
if exist "C:\Program Files\Git\bin\git.exe" (
    set "GIT_PATH=C:\Program Files\Git\bin\git.exe"
    echo [OK] Found Git at: C:\Program Files\Git\bin\git.exe
) else if exist "C:\Program Files (x86)\Git\bin\git.exe" (
    set "GIT_PATH=C:\Program Files (x86)\Git\bin\git.exe"
    echo [OK] Found Git at: C:\Program Files (x86)\Git\bin\git.exe
) else (
    echo [ERROR] Git not found in common locations
    echo.
    echo Please:
    echo 1. Make sure Git is installed
    echo 2. Restart your computer
    echo 3. Or add Git to PATH manually
    echo.
    pause
    exit /b 1
)

echo.
echo Using Git: %GIT_PATH%
echo.

REM Initialize git
echo [1/6] Initializing git repository...
"%GIT_PATH%" init
if errorlevel 1 (
    echo [ERROR] Failed to initialize git
    pause
    exit /b 1
)

REM Add files
echo [2/6] Adding files...
"%GIT_PATH%" add .
if errorlevel 1 (
    echo [ERROR] Failed to add files
    pause
    exit /b 1
)

REM Create commit
echo [3/6] Creating commit...
"%GIT_PATH%" commit -m "Initial commit: AI Fake Message and Link Detection System"
if errorlevel 1 (
    echo [WARNING] Commit may have failed or already exists
)

REM Add remote
echo [4/6] Setting up remote repository...
"%GIT_PATH%" remote remove origin >nul 2>&1
"%GIT_PATH%" remote add origin https://github.com/madhurakulkarni24/Fake-Link-detector.git
if errorlevel 1 (
    echo [ERROR] Failed to add remote
    pause
    exit /b 1
)

REM Set branch
echo [5/6] Setting branch to main...
"%GIT_PATH%" branch -M main
if errorlevel 1 (
    echo [WARNING] Branch command failed
)

echo.
echo ======================================================================
echo [6/6] Ready to push to GitHub!
echo ======================================================================
echo.
echo You will be prompted for authentication:
echo   Username: madhurakulkarni24
echo   Password: Use Personal Access Token
echo.
echo Get token from: https://github.com/settings/tokens
echo   - Click "Generate new token (classic)"
echo   - Select "repo" scope
echo   - Copy and use as password
echo.
echo Press any key to push to GitHub...
pause

echo.
echo Pushing to GitHub...
"%GIT_PATH%" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Push failed. This is normal - you need to authenticate.
    echo ======================================================================
    echo.
    echo Try running this command manually:
    echo   "%GIT_PATH%" push -u origin main
    echo.
    echo When prompted:
    echo   Username: madhurakulkarni24
    echo   Password: [Your Personal Access Token]
    echo.
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! Project uploaded to GitHub!
    echo ======================================================================
    echo.
    echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

echo.
pause

