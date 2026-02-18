@echo off
echo ========================================
echo Medical ChatBot Setup and Run
echo ========================================
echo.

echo Step 1: Installing dependencies...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo Step 2: Installing Ollama models...
echo This may take a few minutes...
ollama pull llama3.2
ollama pull nomic-embed-text

echo.
echo Step 3: Starting the application...
echo.
echo The web interface will be available at: http://127.0.0.1:8000
echo Press Ctrl+C to stop the server
echo.
python app.py
