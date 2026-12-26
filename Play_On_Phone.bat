@echo off
cd /d "%~dp0"
echo Starting Hooters Wing It Mobile Server...
start "" "http://localhost:8088/"
powershell -ExecutionPolicy Bypass -File "%~dp0serve_mobile.ps1" -Port 8088
pause
