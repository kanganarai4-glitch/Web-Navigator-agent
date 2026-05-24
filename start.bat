@echo off
TITLE Web Navigator AI Runner
COLOR 0B
echo ==========================================================
echo           STARTING WEB NAVIGATOR AI AGENT
echo ==========================================================
echo.

:: Check if backend virtual environment exists
if not exist "backend\venv" (
    echo [WARNING] Python virtual environment not found in backend/venv!
    echo Please run the installation steps first.
    pause
    exit /b
)

:: Start the Python backend in a new cmd window
echo [SYSTEM] Launching FastAPI Backend on port 8000...
start "FastAPI Backend" cmd /k "cd backend && venv\Scripts\activate && uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"

:: Start the React frontend in a new cmd window
echo [SYSTEM] Launching React/Vite Frontend on port 8080...
start "Vite Frontend" cmd /k "cd frontend && npm run dev"

echo.
echo ==========================================================
echo  FastAPI Backend is launching at: http://127.0.0.1:8000
echo  React Frontend is launching at:  http://localhost:8080
echo ==========================================================
echo.
echo Close the newly opened terminal windows to stop the servers.
pause
