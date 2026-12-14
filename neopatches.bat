@echo off
title Colin McRae Rally - modern PC patcher
rem Double-click to start, or drag your Rally.exe onto this file.
powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0neopatches.ps1" %*
echo.
pause
