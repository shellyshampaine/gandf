@echo off
REM Creates a virtual environment in .venv and installs the dependencies.
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 -m venv .venv
) else (
    python -m venv .venv
)
if errorlevel 1 (
    echo Could not create the virtual environment. Is Python 3 installed?
    pause
    exit /b 1
)

.venv\Scripts\python.exe -m pip install --upgrade pip
.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 (
    echo Installing the dependencies failed.
    pause
    exit /b 1
)

echo.
echo Done. Run the game with:
echo     .venv\Scripts\python.exe version3.py
pause
