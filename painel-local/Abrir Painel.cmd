@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Instale o Node.js em nodejs.org e abra de novo. & pause & exit /b 1)
node server.js
pause
