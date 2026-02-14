@echo off
REM Sangram Patra's SAP AI Dashboard - Quick Git Setup Script (Windows)
REM This script helps you quickly deploy your dashboard to GitHub

echo ================================================
echo Sangram Patra's SAP AI Dashboard
echo GitHub Deployment Script (Windows)
echo ================================================
echo.

REM Check if git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo X Git is not installed!
    echo Please install Git first:
    echo   Download from: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Get user input
set /p github_user="Enter your GitHub username (default: sangrampatra): "
if "%github_user%"=="" set github_user=sangrampatra

set /p repo_name="Enter repository name (default: sap-ai-dashboard): "
if "%repo_name%"=="" set repo_name=sap-ai-dashboard

echo.
echo Configuration:
echo   GitHub User: %github_user%
echo   Repository: %repo_name%
echo   URL: https://github.com/%github_user%/%repo_name%
echo.

set /p confirm="Is this correct? (y/n): "
if /i not "%confirm%"=="y" (
    echo Setup cancelled.
    pause
    exit /b 0
)

echo.
echo ================================================
echo Setting up Git repository...
echo ================================================
echo.

REM Initialize git if not already initialized
if not exist .git (
    echo [*] Initializing Git repository...
    git init
    echo [OK] Git initialized
) else (
    echo [OK] Git already initialized
)

REM Check git config
git config user.name >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo.
    set /p git_name="Enter your name for Git commits: "
    git config user.name "%git_name%"
    echo [OK] Git name configured
)

git config user.email >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo.
    set /p git_email="Enter your email for Git commits: "
    git config user.email "%git_email%"
    echo [OK] Git email configured
)

echo.
echo ================================================
echo Adding files to Git...
echo ================================================
echo.

REM Add all files
git add .
echo [OK] Files added

REM Commit
git commit -m "Initial commit - Sangram Patra's SAP AI Dashboard"
echo [OK] Changes committed

REM Add remote (if not exists)
git remote get-url origin >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    git remote add origin "https://github.com/%github_user%/%repo_name%.git"
    echo [OK] Remote added: https://github.com/%github_user%/%repo_name%.git
) else (
    echo [OK] Remote already exists
)

REM Rename branch to main
git branch -M main
echo [OK] Branch renamed to main

echo.
echo ================================================
echo Ready to push to GitHub!
echo ================================================
echo.
echo *** IMPORTANT: Before pushing, make sure you have:
echo    1. Created the repository on GitHub
echo    2. Set it to Public visibility
echo    3. Generated a personal access token (if using HTTPS)
echo.
echo To create the repository:
echo    1. Go to: https://github.com/new
echo    2. Repository name: %repo_name%
echo    3. Description: Sangram Patra's SAP AI Dashboard - AI-Powered Expert Advisor
echo    4. Visibility: Public
echo    5. Click 'Create repository'
echo.

set /p repo_created="Have you created the repository on GitHub? (y/n): "
if /i not "%repo_created%"=="y" (
    echo.
    echo Please create the repository first, then run:
    echo   git push -u origin main
    echo.
    pause
    exit /b 0
)

echo.
echo Pushing to GitHub...
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ================================================
    echo [OK] SUCCESS! Dashboard pushed to GitHub!
    echo ================================================
    echo.
    echo Next steps:
    echo 1. Enable GitHub Pages:
    echo    - Go to: https://github.com/%github_user%/%repo_name%/settings/pages
    echo    - Source: main branch, / (root^)
    echo    - Click Save
    echo.
    echo 2. Wait 2-3 minutes for deployment
    echo.
    echo 3. Access your dashboard at:
    echo    https://%github_user%.github.io/%repo_name%/
    echo.
    echo 4. Share with the SAP community!
    echo.
) else (
    echo.
    echo [X] Push failed!
    echo.
    echo Common issues:
    echo 1. Repository doesn't exist - Create it first on GitHub
    echo 2. Authentication failed - Set up a personal access token
    echo 3. Permission denied - Check repository permissions
    echo.
    echo For help, see: GITHUB_DEPLOYMENT.md
    echo.
)

pause
