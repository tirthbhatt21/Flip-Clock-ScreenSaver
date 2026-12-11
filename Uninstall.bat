
@echo off
setlocal EnableExtensions
title FlipClock Screensaver Uninstaller

set "APP_NAME=FlipClockScreensaver"
set "DEST=%WINDIR%\System32\%APP_NAME%.scr"

echo.
echo ==========================================
echo      FLIP CLOCK SCREENSAVER UNINSTALLER
echo ==========================================
echo.

:: Request Administrator permission
fltmc >nul 2>&1
if errorlevel 1 (
    echo Requesting Administrator permission...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Remove registration only if it points to this screensaver
set "CURRENT="

for /f "tokens=2,*" %%A in ('reg query "HKCU\Control Panel\Desktop" /v SCRNSAVE.EXE 2^>nul ^| findstr /i "SCRNSAVE.EXE"') do (
    set "CURRENT=%%B"
)

if /i "%CURRENT%"=="%DEST%" (
    reg delete "HKCU\Control Panel\Desktop" /v SCRNSAVE.EXE /f >nul 2>&1
    reg add "HKCU\Control Panel\Desktop" /v ScreenSaveActive /t REG_SZ /d 0 /f >nul
)

:: Delete installed screensaver
if exist "%DEST%" (
    del /F /Q "%DEST%"
)

echo.
echo ==========================================
echo       UNINSTALLATION COMPLETED
echo ==========================================
echo.
echo Screensaver executable removed.
echo.
echo Your personal settings and logs were preserved:
echo %%LOCALAPPDATA%%\FlipClockScreensaver
echo.
echo Windows screen saver settings have been updated.
echo.
pause
exit /b 0
