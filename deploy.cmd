@echo off
setlocal
cd /d "%~dp0"

where npm.cmd >nul 2>&1
if errorlevel 1 (
  echo Please install Node.js, then run this file again.
  pause
  exit /b 1
)

if not exist ".vercel\project.json" (
  echo Vercel project link is missing. Run: npx --yes vercel link
  pause
  exit /b 1
)

echo Deploying website to Vercel production...
call npx --yes vercel deploy --prod --yes
if errorlevel 1 (
  echo.
  echo Deployment failed. See the error above.
  echo If login is required, run: npx --yes vercel login
  pause
  exit /b 1
)

echo.
echo Deployment successful: https://an-hoi-quy-hue.vercel.app
set "CHROME_EXE="
if exist "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if defined CHROME_EXE start "" "%CHROME_EXE%" "https://an-hoi-quy-hue.vercel.app"
pause
exit /b 0
