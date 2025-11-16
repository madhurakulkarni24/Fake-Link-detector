@echo off
REM Clear Windows Credential Manager entries for GitHub

echo ======================================================================
echo Clear GitHub Credentials
echo ======================================================================
echo.
echo This will help you clear cached GitHub credentials.
echo.
echo Manual steps:
echo   1. Press Windows Key + R
echo   2. Type: control /name Microsoft.CredentialManager
echo   3. Click "Windows Credentials"
echo   4. Find any entries with "github.com" or "git:"
echo   5. Click on them and click "Remove"
echo.
echo Or use this command (run as Administrator):
echo   cmdkey /delete:git:https://github.com
echo.
echo After clearing credentials, run: FINAL_PUSH.bat
echo.
pause

