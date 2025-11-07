@echo off
echo Building Sentinel Agent for Windows...
echo.

REM Install dependencies
pip install -r requirements.txt


REM Try to run PyInstaller directly, fallback to python -m PyInstaller if not found
where pyinstaller >nul 2>nul
if %ERRORLEVEL%==0 (
	pyinstaller --onefile --windowed --name "SentinelAgent" main.py
) else (
	python -m PyInstaller --onefile --windowed --name "SentinelAgent" main.py
)

echo.
echo Build complete! Executable is in dist\SentinelAgent.exe
pause
