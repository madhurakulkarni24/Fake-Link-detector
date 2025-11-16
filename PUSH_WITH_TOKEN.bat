@echo off
REM Push using Personal Access Token directly in URL

echo ======================================================================
echo Push to GitHub using Personal Access Token
echo ======================================================================
echo.
echo This method embeds your token in the URL (more secure than prompt)
echo.
echo Step 1: Get your Personal Access Token
echo   Go to: https://github.com/settings/tokens
echo   Generate new token (classic) with "repo" scope
echo   Copy the token (starts with ghp_)
echo.
echo Step 2: Enter your token below
echo.
set /p TOKEN="Enter your Personal Access Token: "

if "%TOKEN%"=="" (
    echo ERROR: No token entered!
    pause
    exit /b 1
)

echo.
echo Step 3: Configuring remote with token...
"C:\Program Files\Git\bin\git.exe" remote set-url origin https://madhurakulkarni24:%TOKEN%@github.com/madhurakulkarni24/Fake-Link-detector.git

echo.
echo Step 4: Pushing to GitHub...
"C:\Program Files\Git\bin\git.exe" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Push failed!
    echo ======================================================================
    echo Possible issues:
    echo 1. Token is incorrect
    echo 2. Token doesn't have "repo" scope
    echo 3. Token expired
    echo 4. Wrong repository URL
    echo.
    echo Try getting a new token and run this script again.
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! All files uploaded to GitHub!
    echo ======================================================================
    echo.
    echo View your project at:
    echo https://github.com/madhurakulkarni24/Fake-Link-detector
    echo.
    echo Note: Remove token from URL for security:
    echo   git remote set-url origin https://github.com/madhurakulkarni24/Fake-Link-detector.git
    echo ======================================================================
)

pause

