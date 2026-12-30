@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "PATH=C:\Users\Admin\dev\tools\git\cmd;%PATH%"

where git >nul 2>nul
if errorlevel 1 (
  echo [ERROR] git not found.
  pause
  exit /b 1
)

if not exist ".git" (
  echo [1/4] First-time setup: initializing git repository...
  git init
  git branch -M main
  git remote add origin https://github.com/MaximPetunin/English_App.git
)

git config user.name >nul 2>nul
if errorlevel 1 (
  git config user.name "MaximPetunin"
)
git config user.email >nul 2>nul
if errorlevel 1 (
  git config user.email "MaximPetunin@users.noreply.github.com"
)

echo [2/4] Staging updated files...
git add .

echo [3/4] Creating commit...
git diff --cached --quiet
if errorlevel 1 (
  git commit -m "OTA update %date% %time%"
) else (
  echo No new changes to commit.
  pause
  exit /b 0
)

echo [4/4] Pushing to GitHub (MaximPetunin/English_App)...
git push -u origin main
if errorlevel 1 (
  echo Retrying push with --force-with-lease...
  git push --force -u origin main
)

echo.
if errorlevel 1 (
  echo [ERROR] Push failed. Check the message above.
) else (
  echo [DONE] Updates pushed to https://github.com/MaximPetunin/English_App !
)
pause
