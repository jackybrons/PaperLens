@echo off
cd /d "%~dp0"
set "PYTHON=python"
if exist ".venv\Scripts\python.exe" set "PYTHON=.venv\Scripts\python.exe"
"%PYTHON%" -B -c "import flask, pymupdf, requests" >nul 2>&1
if errorlevel 1 (
  python -m venv .venv || goto failed
  ".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto failed
  set "PYTHON=.venv\Scripts\python.exe"
)
"%PYTHON%" -B reader.py
if not errorlevel 1 exit /b
:failed
echo Install Python 3.11+ and check the network, then try again.
pause
