@echo off
title Clean System Temporary Files
color 0A

echo Cleaning temporary files and skipping locked/active files...
echo.

:: 1. Clean User %TEMP%
if exist "%temp%" (
    del /s /f /q /a "%temp%\*.*" >nul 2>&1
    for /f "delims=" %%d in ('dir "%temp%" /ad /b /s 2^>nul ^| sort /r') do rd /s /q "%%d" >nul 2>&1
)

:: 2. Clean Windows Temp
if exist "C:\Windows\Temp" (
    del /s /f /q /a "C:\Windows\Temp\*.*" >nul 2>&1
    for /f "delims=" %%d in ('dir "C:\Windows\Temp" /ad /b /s 2^>nul ^| sort /r') do rd /s /q "%%d" >nul 2>&1
)

:: 3. Clean Prefetch
if exist "C:\Windows\Prefetch" (
    del /s /f /q /a "C:\Windows\Prefetch\*.*" >nul 2>&1
    for /f "delims=" %%d in ('dir "C:\Windows\Prefetch" /ad /b /s 2^>nul ^| sort /r') do rd /s /q "%%d" >nul 2>&1
)

:: 4. Clean Recent Files
if exist "%AppData%\Microsoft\Windows\Recent" (
    del /s /f /q /a "%AppData%\Microsoft\Windows\Recent\*.*" >nul 2>&1
    for /f "delims=" %%d in ('dir "%AppData%\Microsoft\Windows\Recent" /ad /b /s 2^>nul ^| sort /r') do rd /s /q "%%d" >nul 2>&1
)

cls
echo ================================================================
echo   Cleanup Complete!
echo   (Active, locked, and system-in-use files were safely skipped)
echo   Closing automatically in 3 seconds...
echo ================================================================

timeout /t 3 /nobreak >nul
exit

