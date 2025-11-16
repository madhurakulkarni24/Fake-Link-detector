@echo off
REM EASIEST WAY TO UPLOAD - Just enter your token

echo ======================================================================
echo EASY UPLOAD TO GITHUB
echo Repository: https://github.com/madhurakulkarni24/Fake-Link-detector
echo ======================================================================
echo.
echo Your files are ready to upload!
echo.
echo You need a Personal Access Token from GitHub.
echo.
echo HOW TO GET TOKEN:
echo   1. Go to: https://github.com/settings/tokens
echo   2. Click "Generate new token" ^> "Generate new token (classic)"
echo   3. Name: "Fake Detection Project"
echo   4. Check the box: repo (full control)
echo   5. Click "Generate token"
echo   6. COPY THE TOKEN (starts with ghp_)
echo.
echo ======================================================================
echo.
set /p TOKEN="Paste your Personal Access Token here: "

if "%TOKEN%"=="" (
    echo.
    echo ERROR: No token entered!
    echo Please run this script again and enter your token.
    pause
    exit /b 1
)

echo.
echo Uploading files to GitHub...
echo.

REM Update remote URL with token
"C:\Program Files\Git\bin\git.exe" remote set-url origin https://madhurakulkarni24:%TOKEN%@github.com/madhurakulkarni24/Fake-Link-detector.git

REM Push
"C:\Program Files\Git\bin\git.exe" push -u origin main

if errorlevel 1 (
    echo.
    echo ======================================================================
    echo UPLOAD FAILED
    echo ======================================================================
    echo.
    echo Possible reasons:
    echo   1. Token is wrong - make sure you copied it correctly
    echo   2. Token doesn't have "repo" scope - regenerate with repo access
    echo   3. Token expired - generate a new one
    echo.
    echo Try again with a fresh token.
    echo ======================================================================
) else (
    echo.
    echo ======================================================================
    echo SUCCESS! ALL FILES UPLOADED!
    echo ======================================================================
    echo.
    echo Your project is now on GitHub:
    echo https://github.com/madhurakulkarni24/Fake-Link-detector
    echo.
    echo All your files are now visible!
    echo ======================================================================
    echo.
    echo Removing token from URL for security...
    "C:\Program Files\Git\bin\git.exe" remote set-url origin https://github.com/madhurakulkarni24/Fake-Link-detector.git
    echo Done!
)

pause

