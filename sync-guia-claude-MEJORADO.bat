@echo off
setlocal enabledelayedexpansion
cls

REM Configurar codificación UTF-8
chcp 65001 >nul 2>&1

echo.
echo ========================================
echo   Sincronizador: Google Drive to GitHub
echo ========================================
echo.

REM Cambiar a la carpeta correcta
cd /d "I:\Mi unidad\Guia_Claude"

if errorlevel 1 (
  echo ERROR: No se pudo acceder a la carpeta
  echo Verifica que la ruta es correcta:
  echo I:\Mi unidad\Guia_Claude\
  pause
  exit /b 1
)

echo [OK] Directorio: %cd%
echo.

REM Ver estado
echo [1/4] Verificando cambios...
git status --short
echo.

REM Agregar cambios
echo [2/4] Agregando cambios...
git add .
if errorlevel 1 (
  echo ERROR en git add
  pause
  exit /b 1
)

REM Crear commit
echo [3/4] Creando commit...
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c-%%a-%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a:%%b)

git commit -m "Actualizar guia [%mydate% %mytime%]"
if errorlevel 1 (
  echo Nota: No hay cambios para hacer commit (puede ser normal)
)

REM Push
echo [4/4] Enviando a GitHub...
git push origin main

if errorlevel 0 (
  echo.
  echo ========================================
  echo   ^!^!^! EXITO ^!^!^!
  echo ========================================
  echo.
  echo [OK] Cambios publicados en GitHub
  echo [OK] Tu guia se actualiza en:
  echo [OK] https://juan890220.github.io/guia-claude/
  echo.
  echo Espera 30-60 segundos para ver los cambios.
  echo.
  timeout /t 5
) else (
  echo.
  echo ========================================
  echo   ERROR EN LA SINCRONIZACION
  echo ========================================
  echo.
  echo Si hay error de autenticacion:
  echo 1. Abre PowerShell en la carpeta
  echo 2. Ejecuta: git push origin main
  echo 3. Autoriza en el navegador que se abre
  echo.
  pause
)
