@echo off
setlocal
title Luna
cd /d "%~dp0"
where ollama >nul 2>nul && (ollama list >nul 2>nul || start "" /min ollama serve)
where py >nul 2>nul
if errorlevel 1 (
    python "%~dp0luna.py" --workspace "%~dp0.."
) else (
    py -3 "%~dp0luna.py" --workspace "%~dp0.."
)
if errorlevel 1 pause
