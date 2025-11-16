@echo off
REM Fix authentication and push to GitHub

echo ======================================================================
echo Fix Authentication and Push to GitHub
echo ======================================================================
echo.

REM Clear any cached credentials
echo Clearing cached credentials...
cmdkey /list | findstr /i "git" >nul
if %errorlevel% == 0 (
    echo Found cached credentials. You may need to clear them manually.
    echo Go to: Control Panel ^> Credential Manager ^> Windows Credentials
    echo Remove any GitHub entries
)

echo.
echo Setting up for correct GitHub account: madhurakulkarni24
echo.

REM Configure git to use the correct account
"C:\Program Files\Git\bin\git.exe" config user.name "madhurakulkarni24"
"C:\Program Files\Git\bin\git.exe" config user.email "your-email@example.com"

echo.
echo ======================================================================
echo Ready to push!
echo ======================================================================
echo.
echo When you run the push command, you'll be asked for:
echo   Username: madhurakulkarni24
echo   Password: [Your Personal Access Token for madhurakulkarni24 account]
echo.
echo IMPORTANT: Make sure you use credentials for madhurakulkarni24 account!
echo.
echo Get Personal Access Token:
echo   1. Login to GitHub as madhurakulkarni24
echo   2. Go to: https://github.com/settings/tokens
echo   3. Generate new token (classic) with "repo" scope
echo   4. Copy the token
echo.
echo Press any key to attempt push...
pause

echo.
echo Pushing to GitHub...
"C:\Program Files\Git\bin\git.exe" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Push failed. This usually means:
    echo ======================================================================
    echo 1. Wrong credentials - make sure you use madhurakulkarni24 account
    echo 2. Need Personal Access Token - not your password
    echo 3. Token doesn't have "repo" scope
    echo.
    echo Try running manually:
    echo   "C:\Program Files\Git\bin\git.exe" push -u origin main
    echo.
    echo Then enter:
    echo   Username: madhurakulkarni24
    echo   Password: [Your Personal Access Token]
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! Project uploaded!
    echo ======================================================================
    echo.
    echo View at: https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

pause

