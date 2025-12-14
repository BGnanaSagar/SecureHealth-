@echo off
REM SecureHealth App - Run Script for Windows
echo ========================================
echo SecureHealth Application Startup
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8+ and try again
    pause
    exit /b 1
)

echo [1/5] Checking Python installation...
python --version
echo.

REM Check if virtual environment exists, create if not
if not exist "venv\" (
    echo [2/5] Creating virtual environment...
    python -m venv venv
    if errorlevel 1 (
        echo ERROR: Failed to create virtual environment
        pause
        exit /b 1
    )
    echo Virtual environment created successfully.
) else (
    echo [2/5] Virtual environment already exists.
)
echo.

REM Activate virtual environment
echo [3/5] Activating virtual environment...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ERROR: Failed to activate virtual environment
    pause
    exit /b 1
)
echo Virtual environment activated.
echo.

REM Install/upgrade dependencies
echo [4/5] Installing/updating dependencies...
pip install --upgrade pip >nul 2>&1
pip install -r requirements.txt
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo Dependencies installed successfully.
echo.

REM Check if ML model exists, train if not
if not exist "ml_model.pkl" (
    echo [5/5] ML model not found. Training model...
    python train_model.py
    if errorlevel 1 (
        echo ERROR: Failed to train ML model
        pause
        exit /b 1
    )
    echo ML model trained successfully.
) else (
    echo [5/5] ML model found. Skipping training.
)
echo.

REM Start the server
echo ========================================
echo Starting SecureHealth Server...
echo ========================================
echo Server will be available at: http://localhost:8000
echo Press Ctrl+C to stop the server
echo.
python main.py

