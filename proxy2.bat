@echo off
color 0A
title My Batch Tool

:MENU
cls
echo ========================================
echo          Welcome to My Tool!
echo ========================================
echo.
echo   [1] Clean Temp Files
echo   [2] System Info
echo   [3] Check Internet (Ping)
echo   [0] Exit
echo.
set /p choice=Choose an option: 

if "%choice%"=="1" goto OPTION1
if "%choice%"=="2" goto OPTION2
if "%choice%"=="3" goto OPTION3
if "%choice%"=="0" exit
goto MENU

:OPTION1
cls
echo Cleaning temporary files...
del /q /f /s %TEMP%\* >nul 2>&1
echo Done!
pause
goto MENU

:OPTION2
cls
echo Fetching System Info...
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type"
pause
goto MENU

:OPTION3
cls
echo Testing connection...
ping 8.8.8.8
pause
goto MENU
