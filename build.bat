@echo off
setlocal
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
    echo Python not found. Install Python 3 and check "Add to PATH" during setup.
    echo   https://www.python.org/downloads/
    pause
    exit /b 1
)

python -c "import PyInstaller" >nul 2>nul
if errorlevel 1 (
    echo PyInstaller missing. Installing now...
    python -m pip install --quiet pyinstaller
    if errorlevel 1 (
        echo Failed to install PyInstaller. Try: python -m pip install pyinstaller
        pause
        exit /b 1
    )
)

python candy_builder.py
if errorlevel 1 pause
