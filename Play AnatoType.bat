@echo off
title AnatoType - Offline 3D Anatomy
cd /d "%~dp0"

set PORT=8765
set PYCMD=python
where python >nul 2>&1
if errorlevel 1 set PYCMD=py -3

for /f "delims=" %%i in ('%PYCMD% -c "import socket; s=socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.connect(('8.8.8.8',80)); print(s.getsockname()[0]); s.close()" 2^>nul') do set LANIP=%%i

cls
echo ============================================================
echo   AnatoType - 100%% Offline 3D Human Anatomy (2,827 Parts)
echo ============================================================
echo.
echo   Opening in your browser:  http://localhost:%PORT%
if defined LANIP (
echo   Open on your phone Wi-Fi: http://%LANIP%:%PORT%
) else (
echo   (Offline mode - local PC ready at http://localhost:%PORT%)
)
echo.
echo   Keep this window open while studying. Close it when done.
echo ============================================================
echo.

start "" "http://localhost:%PORT%"
%PYCMD% -m http.server %PORT% --bind 0.0.0.0
pause
