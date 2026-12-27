@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" py -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
if not exist ".env" copy .env.example .env >nul
where tesseract >nul 2>&1
if errorlevel 1 (
  echo.
  echo [WARNING] Tesseract OCR executable not found in PATH.
  echo Result screenshots cannot be auto-read until Tesseract is installed.
  echo See README.md for setup instructions.
  echo.
)
notepad .env
.venv\Scripts\python.exe -m suchfaceit.bot
pause
