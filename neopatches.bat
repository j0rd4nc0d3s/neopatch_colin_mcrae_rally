@echo off
title neopatches
rem Double-click to start, or drag your game .exe onto this file.
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0neopatches.ps1" %*
echo.
pause
