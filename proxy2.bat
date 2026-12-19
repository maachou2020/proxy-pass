@echo off
title Clean System Temporary Files
color 0A

:: Request Administrator Privileges Automatically (Essential for Prefetch)
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo Requesting administrative privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo Cleaning temporary files, Prefetch, and Recent...
echo.

:: 1. Clean User %TEMP%
if exist "%temp%" (
    del /f /s /q "%temp%\*.*" >nul 2>&1
    for /d %%p in ("%temp%\*.*") do rd /s /q "%%p" >nul 2>&1
)

:: 2. Clean Windows Temp
if exist "%windir%\Temp" (
    del /f /s /q "%windir%\Temp\*.*" >nul 2>&1
    for /d %%p in ("%windir%\Temp\*.*") do rd /s /q "%%p" >nul 2>&1
)

:: 3. Clean Prefetch
if exist "%windir%\Prefetch" (
    del /f /s /q "%windir%\Prefetch\*.*" >nul 2>&1
    for /d %%p in ("%windir%\Prefetch\*.*") do rd /s /q "%%p" >nul 2>&1
)

:: 4. Clean Recent Files (Fixes protected system files issue)
set "recent=%userprofile%\AppData\Roaming\Microsoft\Windows\Recent"
if exist "%recent%" (
    attrib -r -s -h "%recent%\*.*" /s /d >nul 2>&1
    del /f /q "%recent%\*.lnk" >nul 2>&1
    del /f /s /q "%recent%\AutomaticDestinations\*.*" >nul 2>&1
    del /f /s /q "%recent%\CustomDestinations\*.*" >nul 2>&1
    for /d %%p in ("%recent%\*.*") do (
        if /i not "%%~nxp"=="AutomaticDestinations" if /i not "%%~nxp"=="CustomDestinations" rd /s /q "%%p" >nul 2>&1
    )
)

cls
echo ================================================================
echo   Cleanup Complete! (Temp, Windows Temp, Prefetch, Recent)
echo   Active and protected system files were safely skipped.
echo   Closing automatically in 3 seconds...
echo ================================================================

timeout /t 3 /nobreak >nul
exit
