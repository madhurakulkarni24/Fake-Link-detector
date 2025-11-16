@echo off
REM Final Push to GitHub - Run this to upload your project

echo ======================================================================
echo Push Project to GitHub
echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.
echo Everything is ready! Pushing to GitHub...
echo.
echo You will be prompted for:
echo   Username: madhurakulkarni24
echo   Password: [Your Personal Access Token]
echo.
echo ======================================================================
echo.

"C:\Program Files\Git\bin\git.exe" push -u origin main

echo.
if errorlevel 1 (
    echo ======================================================================
    echo Authentication Required
    echo ======================================================================
    echo.
    echo Get Personal Access Token:
    echo   1. Go to: https://github.com/settings/tokens
    echo   2. Click "Generate new token (classic)"
    echo   3. Name: "Fake Detection Project"
    echo   4. Select scope: repo (check the box)
    echo   5. Click "Generate token"
    echo   6. COPY THE TOKEN (you won't see it again!)
    echo.
    echo Then run this script again and paste the token as password.
    echo ======================================================================
) else (
    echo ======================================================================
    echo SUCCESS! Your project is now on GitHub!
    echo ======================================================================
    echo.
    echo View it at: https://github.com/madhurakulkarni24/Fake-Link-detector
    echo ======================================================================
)

pause

