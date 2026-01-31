@echo off
setlocal enabledelayedexpansion

echo ==========================================
echo       Prakash Dashboard Runner
echo ==========================================

:: 1. Check if Python is installed
python --version >nul 2>&1
if !errorlevel! neq 0 (
    echo [ERROR] Python is not installed or not in your PATH.
    echo Please install Python from https://www.python.org/
    echo Make sure to check "Add Python to PATH" during installation.
    pause
    exit /b 1
)

:: 2. Check if dependencies are already installed to skip long wait
echo Checking for required libraries...
python -c "import dash, dash_bootstrap_components, pandas, requests, plotly, waitress, openpyxl" >nul 2>&1
if !errorlevel! neq 0 (
    echo [1/2] Installing/Updating dependencies...
    echo (This might take a minute the first time)
    python -m pip install -r requirements.txt --user
    
    if !errorlevel! neq 0 (
        echo [RETRYING] Failed with --user flag, trying standard install...
        python -m pip install -r requirements.txt
    )
    
    if !errorlevel! neq 0 (
        echo [ERROR] Failed to install dependencies. 
        echo Please try running: python -m pip install -r requirements.txt manually.
        pause
        exit /b 1
    )
) else (
    echo [1/2] Dependencies already satisfied.
)

:: 3. Start the application
echo [2/2] Starting the Dashboard...
echo Dashboard will be available at http://localhost:8050
echo ------------------------------------------

:: Run with python app.py
python app.py

if !errorlevel! neq 0 (
    echo.
    echo [ERROR] The application stopped unexpectedy.
    echo Error code: !errorlevel!
    pause
    exit /b 1
)

pause
