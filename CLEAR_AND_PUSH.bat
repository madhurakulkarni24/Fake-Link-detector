@echo off
REM Clear credentials and push with correct account

echo ======================================================================
echo Clear Old Credentials and Push to GitHub
echo ======================================================================
echo.

set "GIT_CMD=C:\Program Files\Git\bin\git.exe"

echo Step 1: Clearing cached credentials...
echo.
echo Please do this manually:
echo   1. Press Windows Key + R
echo   2. Type: control /name Microsoft.CredentialManager
echo   3. Click "Windows Credentials"
echo   4. Find and REMOVE any entries with:
echo      - "github.com"
echo      - "git:"
echo      - "GitHub"
echo   5. Close Credential Manager
echo.
echo Press any key after you've cleared the credentials...
pause

echo.
echo Step 2: Setting up for correct account...
"%GIT_CMD%" config user.name "madhurakulkarni24"

echo.
echo Step 3: Pushing to GitHub...
echo.
echo You will be prompted for:
echo   Username: madhurakulkarni24
echo   Password: [Your Personal Access Token]
echo.
echo Get token: https://github.com/settings/tokens
echo   - Generate new token (classic)
echo   - Select "repo" scope
echo   - Copy the token
echo.
pause

echo.
echo Pushing...
"%GIT_CMD%" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo Push failed. Make sure:
    echo ======================================================================
    echo 1. You cleared old credentials (see Step 1 above)
    echo 2. You're using madhurakulkarni24 account token
    echo 3. Token has "repo" scope
    echo.
    echo Try using URL with token:
    echo   "%GIT_CMD%" remote set-url origin https://madhurakulkarni24:YOUR_TOKEN@github.com/madhurakulkarni24/Fake-Link-detector.git
    echo   "%GIT_CMD%" push -u origin main
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! Files uploaded!
    echo ======================================================================
    echo https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

pause

