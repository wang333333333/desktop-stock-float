@echo off
chcp 65001 >nul
title Floating Quote - Debug Launcher
cd /d "%~dp0"

if not exist "%~dp0stock_float.ps1" (
    echo [ERROR] stock_float.ps1 not found in this folder.
    echo Keep all files of this package together.
    pause
    exit /b 1
)

echo Starting floating quote window...
echo (this window stays open so you can see errors; closing the window stops watching it)
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0stock_float.ps1"

echo.
echo Window closed. Exit code: %errorlevel%
pause
