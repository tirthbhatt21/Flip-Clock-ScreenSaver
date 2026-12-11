
@echo off
setlocal EnableExtensions
title FlipClock Screensaver Installer

set "APP_NAME=FlipClockScreensaver"
set "SOURCE=%~dp0%APP_NAME%.scr"
set "DEST=%WINDIR%\System32\%APP_NAME%.scr"
set "RUNTIME_URL=https://dotnet.microsoft.com/en-us/download/dotnet/9.0"

echo.
echo ==========================================
echo      FLIP CLOCK SCREENSAVER INSTALLER
echo ==========================================
echo.

:: Check administrator privileges
fltmc >nul 2>&1
if errorlevel 1 (
    echo Requesting Administrator permission...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Check source file
if not exist "%SOURCE%" (
    echo ERROR: %APP_NAME%.scr was not found.
    echo Keep Install.bat in the same folder as the SCR file.
    pause
    exit /b 1
)

:: Check .NET 9 Desktop Runtime
echo Checking .NET 9 Desktop Runtime...

dotnet --list-runtimes 2>nul | findstr /c:"Microsoft.WindowsDesktop.App 9." >nul

if errorlevel 1 (
    echo.
    echo ERROR: .NET 9 Desktop Runtime x64 is not installed.
    echo.
    echo Opening the official Microsoft download page...
    start "" "%RUNTIME_URL%"
    echo Install the .NET 9 Desktop Runtime x64, then run Install.bat again.
    pause
    exit /b 1
)

:: Copy screensaver to System32
echo.
echo Installing screensaver...

copy /Y "%SOURCE%" "%DEST%" >nul

if errorlevel 1 (
    echo ERROR: Could not copy screensaver to System32.
    pause
    exit /b 1
)

:: Register screensaver for current Windows user
reg add "HKCU\Control Panel\Desktop" ^
 /v SCRNSAVE.EXE /t REG_SZ /d "%DEST%" /f >nul

if errorlevel 1 (
    echo ERROR: Could not register screensaver.
    pause
    exit /b 1
)

:: Enable screensaver
reg add "HKCU\Control Panel\Desktop" ^
 /v ScreenSaveActive /t REG_SZ /d 1 /f >nul

echo.
echo ==========================================
echo       INSTALLATION SUCCESSFUL!
echo ==========================================
echo.
echo Installed location:
echo %DEST%
echo.
echo Your screensaver is registered with Windows.
echo Your existing screen timeout is unchanged.
echo.

:: Open Windows Screen Saver Settings
start "" control desk.cpl,,@screensaver

echo You can now configure your screensaver.
echo.
pause
exit /b 0
