@echo off
color 0A
title Auto System Cleaner
cls
echo ========================================
echo    Cleaning system files, please wait...
echo ========================================
echo.

:: 1. تنظيف %TEMP%
del /q /f /s "%TEMP%\*" >nul 2>&1
for /d %%p in ("%TEMP%\*.*") do rmdir "%%p" /s /q >nul 2>&1

:: 2. تنظيف C:\Windows\Temp
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
for /d %%p in ("C:\Windows\Temp\*.*") do rmdir "%%p" /s /q >nul 2>&1

:: 3. تنظيف Recent
del /q /f /s "%APPDATA%\Microsoft\Windows\Recent\*" >nul 2>&1
for /d %%p in ("%APPDATA%\Microsoft\Windows\Recent\*.*") do rmdir "%%p" /s /q >nul 2>&1

:: 4. تنظيف Prefetch
del /q /f /s "C:\Windows\Prefetch\*" >nul 2>&1
for /d %%p in ("C:\Windows\Prefetch\*.*") do rmdir "%%p" /s /q >nul 2>&1

cls
echo ========================================
echo      All Done! System is clean now.
echo ========================================
echo.
pause
