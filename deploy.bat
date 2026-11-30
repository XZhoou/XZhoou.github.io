@echo off
setlocal
cd /d "%~dp0" || goto :failed

:: Get current date and time for the commit message in YYYY-MM-DD HH:MM:SS format
for /f "delims=" %%I in ('powershell -NoProfile -Command "Get-Date -Format \"yyyy-MM-dd HH:mm:ss\""') do set datetime=%%I

echo Updating site at %datetime%...

:: Stage all changes
git add . || goto :failed

:: Commit with timestamp
git diff --cached --quiet
if errorlevel 2 goto :failed
if errorlevel 1 (
    git commit -m "Site update: %datetime%" || goto :failed
)

:: Push to remote
git push || goto :failed

echo.
echo Git push completed. Check the deployment status at:
echo https://github.com/XZhoou/XZhoou.github.io/actions/workflows/deploy.yml
pause
exit /b 0

:failed
echo Upload stopped. See the error above.
pause
exit /b 1
