@echo off
setlocal enabledelayedexpansion
title ABHI Panel

:: Navigate to script directory
cd /d "%~dp0"

:: Detect Python executable
set "PY_CMD="

:: 1. Check if python is in PATH
where python >nul 2>nul
if %errorlevel% equ 0 (
    set "PY_CMD=python"
    goto :found_python
)

:: 2. Check if py launcher is in PATH
where py >nul 2>nul
if %errorlevel% equ 0 (
    set "PY_CMD=py"
    goto :found_python
)

:: 3. Check known installation paths
if exist "%USERPROFILE%\Downloads\py\python.exe" (
    set "PY_CMD=%USERPROFILE%\Downloads\py\python.exe"
    goto :found_python
)

if exist "%LOCALAPPDATA%\Programs\Python\Python311\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python311\python.exe"
    goto :found_python
)

if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python312\python.exe"
    goto :found_python
)

if exist "%LOCALAPPDATA%\Programs\Python\Python310\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Programs\Python\Python310\python.exe"
    goto :found_python
)

if exist "C:\Python311\python.exe" (
    set "PY_CMD=C:\Python311\python.exe"
    goto :found_python
)

if exist "C:\Python312\python.exe" (
    set "PY_CMD=C:\Python312\python.exe"
    goto :found_python
)

if exist "%ProgramFiles%\Python311\python.exe" (
    set "PY_CMD=%ProgramFiles%\Python311\python.exe"
    goto :found_python
)

echo [ERROR] Python not found on this system!
echo Please install Python or add it to your system PATH.
pause
exit /b 1

:found_python
echo ========================================================
echo Using Python: !PY_CMD!
echo ========================================================

echo.
echo Installing requirements from requirements.txt...
"!PY_CMD!" -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo.
    echo [WARNING] There was an issue installing requirements.
)

echo.
echo ========================================================
echo Starting abhi.py...
echo ========================================================
echo.

"!PY_CMD!" abhi.py

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Script exited with code %errorlevel%.
)

pause
