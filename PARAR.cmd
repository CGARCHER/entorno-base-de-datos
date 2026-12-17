@echo off
setlocal
cd /d "%~dp0"
docker compose stop
if errorlevel 1 (
  echo No se ha podido parar el entorno. Comprueba Docker Desktop.
  pause
  exit /b 1
)
echo Entorno parado. Los datos se conservan.
if /I "%~1"=="--prueba" exit /b 0
pause
