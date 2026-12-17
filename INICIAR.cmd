@echo off
setlocal
cd /d "%~dp0"
echo [1/3] Comprobando Docker Desktop...
docker info >nul 2>&1
if errorlevel 1 (
  echo Abre Docker Desktop y espera a que el motor este en marcha.
  echo Si no esta instalado, consulta el primer paso de README.md.
  pause
  exit /b 1
)
echo [2/3] Preparando PostgreSQL y pgAdmin. La primera descarga puede tardar varios minutos.
docker compose up -d --wait --wait-timeout 330
if errorlevel 1 (
  echo No se ha completado el arranque. Revisa el mensaje anterior.
  docker compose ps
  pause
  exit /b 1
)
echo [3/3] Todo listo. Abre http://127.0.0.1:5050
echo pgAdmin: alumno@example.com   Clave: Clase-SQL-2026
echo Servidor PostgreSQL del curso: Practica-SQL
echo Bases: curso para tus tablas y ejemplo para las primeras consultas.
if /I "%~1"=="--prueba" exit /b 0
start "" "http://127.0.0.1:5050"
pause
