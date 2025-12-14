#!/bin/bash

# SecureHealth App - Run Script for macOS/Unix
echo "========================================"
echo "SecureHealth Application Startup"
echo "========================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python 3 is not installed or not in PATH"
    echo "Please install Python 3.8+ and try again"
    exit 1
fi

echo "[1/5] Checking Python installation..."
python3 --version
echo ""

# Check if virtual environment exists, create if not
if [ ! -d "venv" ]; then
    echo "[2/5] Creating virtual environment..."
    python3 -m venv venv
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to create virtual environment"
        exit 1
    fi
    echo "Virtual environment created successfully."
else
    echo "[2/5] Virtual environment already exists."
fi
echo ""

# Activate virtual environment
echo "[3/5] Activating virtual environment..."
source venv/bin/activate
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to activate virtual environment"
    exit 1
fi
echo "Virtual environment activated."
echo ""

# Install/upgrade dependencies
echo "[4/5] Installing/updating dependencies..."
pip install --upgrade pip > /dev/null 2>&1
pip install -r requirements.txt
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to install dependencies"
    exit 1
fi
echo "Dependencies installed successfully."
echo ""

# Check if ML model exists, train if not
if [ ! -f "ml_model.pkl" ]; then
    echo "[5/5] ML model not found. Training model..."
    python train_model.py
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to train ML model"
        exit 1
    fi
    echo "ML model trained successfully."
else
    echo "[5/5] ML model found. Skipping training."
fi
echo ""

# Start the server
echo "========================================"
echo "Starting SecureHealth Server..."
echo "========================================"
echo "Server will be available at: http://localhost:8000"
echo "Press Ctrl+C to stop the server"
echo ""
python main.py

