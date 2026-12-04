@echo off
setlocal
cd /d "%~dp0"

if not exist "backend\.venv\Scripts\python.exe" (
  echo Ambiente Python nao encontrado. Consulta o README para instalar as dependencias.
  pause
  exit /b 1
)
if not exist "frontend\node_modules\.bin\vite.cmd" (
  echo Dependencias do frontend nao encontradas. Executa npm install na pasta frontend.
  pause
  exit /b 1
)

start "Bilheteira Backend Dev" /D "%~dp0backend" cmd /k "title Bilheteira Backend Dev & .venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000"
start "Bilheteira Frontend Dev" /D "%~dp0frontend" cmd /k "title Bilheteira Frontend Dev & node node_modules\vite\bin\vite.js --strictPort"
echo Servidores iniciados. Abre http://localhost:5173 no navegador.
echo Usa stop.bat para os parar.
endlocal
