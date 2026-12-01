@echo off
title VROOM Website Launcher
cd /d "%~dp0"

echo.
echo =====================================
echo          VROOM WEBSITE
echo =====================================
echo.
echo Starting this VROOM copy on port 5518...
echo Website: http://127.0.0.1:5518
echo.

if not exist "index.html" (
    echo ERROR: index.html was not found.
    echo Run this file from the extracted vroom_work folder.
    pause
    exit /b 1
)

REM Refuse to open an older server already occupying this port.
py -c "import socket,sys; s=socket.socket(); r=s.connect_ex(('127.0.0.1',5518)); s.close(); sys.exit(1 if r==0 else 0)"
if errorlevel 1 (
    echo ERROR: Port 5518 is already in use.
    echo Close the other VROOM server window, then run this launcher again.
    pause
    exit /b 1
)

start "VROOM Server - 5518" /D "%~dp0" cmd /k "py -m http.server 5518 --bind 127.0.0.1"
timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:5518/index.html"
