@echo off
REM Final step: Push to GitHub
REM Run this after getting your Personal Access Token

echo ======================================================================
echo Push to GitHub
echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.

"C:\Program Files\Git\bin\git.exe" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Authentication Required
    echo ======================================================================
    echo.
    echo When prompted:
    echo   Username: madhurakulkarni24
    echo   Password: [Your Personal Access Token]
    echo.
    echo Get token from: https://github.com/settings/tokens
    echo   1. Click "Generate new token (classic)"
    echo   2. Select "repo" scope
    echo   3. Copy the token
    echo   4. Use it as password
    echo.
    echo Then run this script again: PUSH_TO_GITHUB.bat
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! Project uploaded to GitHub!
    echo ======================================================================
    echo.
    echo View your project at:
    echo https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

pause

