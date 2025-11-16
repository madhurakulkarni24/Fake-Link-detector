@echo off
REM Simple push script - Run this after getting your token

echo ======================================================================
echo Push to GitHub: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.
echo Your project is ready! All files are committed.
echo.
echo You need a Personal Access Token from GitHub.
echo.
echo Get token:
echo   1. Login to GitHub as: madhurakulkarni24
echo   2. Go to: https://github.com/settings/tokens
echo   3. Generate new token (classic) with "repo" scope
echo   4. Copy the token
echo.
echo Press any key when you have your token ready...
pause

echo.
echo Pushing to GitHub...
echo When prompted, enter:
echo   Username: madhurakulkarni24
echo   Password: [Paste your token here]
echo.

"C:\Program Files\Git\bin\git.exe" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Push failed. Make sure:
    echo ======================================================================
    echo 1. You're using madhurakulkarni24 account (not Madhurak20)
    echo 2. Token has "repo" scope
    echo 3. Token is correct (copy-paste it, don't type)
    echo.
    echo Try again: Run this script again
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! Your project is on GitHub!
    echo ======================================================================
    echo.
    echo View it at: https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

pause

