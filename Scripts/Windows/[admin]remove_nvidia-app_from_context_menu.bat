@echo off
title Remove NVIDIA App Desktop Context Menu

set "REGKEY=HKCR\Directory\Background\shellex\ContextMenuHandlers\NvAppDesktopContext"

echo Removing NVIDIA App from desktop context menu...
echo.

:: Check if the registry key exists
reg query "%REGKEY%" >nul 2>&1
if errorlevel 1 (
    echo NVIDIA context menu entry not found.
    pause
    exit /b
)

:: Delete NVIDIA context menu entry
reg delete "%REGKEY%" /f

if errorlevel 1 (
    echo ERROR: Failed to remove NVIDIA context menu.
) else (
    echo SUCCESS: NVIDIA App removed from desktop context menu!
)

echo.
pause
