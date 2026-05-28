@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

if exist ".venv\\Scripts\\python.exe" (
  ".venv\\Scripts\\python.exe" "Piano_Tiles.py"
  exit /b %errorlevel%
)

echo [run_game] .venv not found. Creating it...

REM Prefer the Windows Python launcher if available.
py -3 -m venv .venv >nul 2>nul
if errorlevel 1 (
  python -m venv .venv
)
if errorlevel 1 (
  echo [run_game] Failed to create venv. Install Python 3.x first.
  exit /b 1
)

echo [run_game] Installing dependencies...
".venv\\Scripts\\python.exe" -m pip install --upgrade pip

if exist "requirements.txt" (
  ".venv\\Scripts\\python.exe" -m pip install -r "requirements.txt"
) else (
  ".venv\\Scripts\\python.exe" -m pip install kivy kivy_deps.sdl2 kivy_deps.glew kivy_deps.angle
)

echo [run_game] Starting game...
".venv\\Scripts\\python.exe" "Piano_Tiles.py"

