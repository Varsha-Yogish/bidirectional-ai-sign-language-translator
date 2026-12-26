@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo BIDIRECTIONAL AI SIGN LANGUAGE TRANSLATOR - Windows Desktop Builder
echo ============================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js LTS is not installed. Install it from https://nodejs.org/ and reopen this file.
  pause
  exit /b 1
)
echo Installing project dependencies...
call npm install
if errorlevel 1 goto failed
echo Building the web app and Windows installer...
call npm run build:win
if errorlevel 1 goto failed
echo.
echo SUCCESS. Check the release folder for BIDIRECTIONAL-AI-SIGN-LANGUAGE-TRANSLATOR-Setup installer.
start "" "%~dp0release"
pause
exit /b 0
:failed
echo.
echo Build failed. Copy the error above and share it for troubleshooting.
pause
exit /b 1
