@echo off
REM ---------- 1) Go to the folder where this .bat file is ----------
cd /d "%~dp0"

REM ---------- 2) Auto-detect Python ----------
for /f "delims=" %%i in ('where python 2^>nul') do (
    set PYTHON=%%i
    goto :found
)
echo Python not found! Please install Python first.
pause
exit /b

:found
echo Using Python at %PYTHON%

REM ---------- 3) Create virtual environment if missing ----------
if not exist venv (
    "%PYTHON%" -m venv venv
)

REM ---------- 4) Activate virtual environment ----------
call venv\Scripts\activate.bat

REM ---------- 5) Install dependencies ----------
pip install -r requirements.txt

REM ---------- 6) Open browser ----------
start "" "http://127.0.0.1:8000"

REM ---------- 7) Run Django server ----------
"%PYTHON%" manage.py runserver --noreload 127.0.0.1:8000

pause
