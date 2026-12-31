@echo off
setlocal
cd /d "%~dp0.."

if not exist ".venv\Scripts\python.exe" (
    py -3.13 -m venv .venv || exit /b 1
)
".venv\Scripts\python.exe" -c "import sys; sys.exit(sys.version_info[:2] != (3, 13))"
if errorlevel 1 (
    echo The existing .venv is not Python 3.13. Rename it and re-run setup.
    exit /b 1
)
".venv\Scripts\python.exe" -m pip install -r requirements.txt || exit /b 1
".venv\Scripts\python.exe" -m playwright install chromium || exit /b 1

echo.
echo Python 3.13 environment is ready. Run .venv\Scripts\activate to start working.
