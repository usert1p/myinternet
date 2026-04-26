@echo off
REM Simple GitHub Upload Batch Script
REM Usage: upload.bat YOUR_GITHUB_TOKEN

setlocal enabledelayedexpansion

if "%1"=="" (
    echo.
    echo ERROR: Token not provided!
    echo.
    echo Usage: upload.bat YOUR_GITHUB_TOKEN
    echo.
    echo Example:
    echo   upload.bat ghp_x1Y2z3A4b5C6d7E8f9G0h1I2j3K4l5M
    echo.
    exit /b 1
)

set "TOKEN=%1"
set "USERNAME=usert1p"
set "REPO=moyinternet"

echo.
echo ========================================
echo GitHub Pages Upload
echo ========================================
echo.

if not exist ".git" (
    echo ERROR: Git repository not found!
    exit /b 1
)

echo Adding remote repository...
git remote remove origin 2>nul
git remote add origin https://%USERNAME%:%TOKEN%@github.com/%USERNAME%/%REPO%.git

echo Setting main branch...
git branch -M main

echo Pushing to GitHub...
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo SUCCESS!
    echo.
    echo Your site will be available at:
    echo https://%USERNAME%.github.io/%REPO%
    echo.
    echo Configure GitHub Pages:
    echo 1. Go to: https://github.com/%USERNAME%/%REPO%/settings/pages
    echo 2. Source Branch: main
    echo 3. Source Folder: / (root)
    echo 4. Click Save
    echo.
    echo Wait 1-2 minutes for deployment...
) else (
    echo.
    echo ERROR: Failed to push!
    echo Check your GitHub token and internet connection
)

endlocal
