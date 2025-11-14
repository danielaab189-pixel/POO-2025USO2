@echo off
echo ========================================
echo SCRIPT PARA SUBIR ARCHIVOS A GITHUB
echo ========================================
echo.

REM Verificar si Git está instalado
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Git no está instalado en tu sistema.
    echo Por favor instala Git desde: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [1/6] Verificando estado del repositorio...
git status

echo.
echo [2/6] Agregando todos los archivos al staging area...
git add .

echo.
echo [3/6] Creando commit con tus cambios...
git commit -m "Subir proyecto de POO - Sistema de Gestión de Vehículos"

echo.
echo [4/6] Verificando rama actual...
git branch

echo.
echo ========================================
echo IMPORTANTE: Antes de continuar, necesitas:
echo.
echo 1. Crear un repositorio en GitHub:
echo    - Ve a https://github.com/new
echo    - Nombre sugerido: DEBER4-POO-Python
echo    - Hazlo público o privado según prefieras
echo    - NO inicialices con README (ya tienes uno)
echo.
echo 2. Copia la URL del repositorio (ejemplo):
echo    https://github.com/TU_USUARIO/DEBER4-POO-Python.git
echo.
echo ========================================
echo.

set /p repo_url="Pega aquí la URL de tu repositorio de GitHub: "

if "%repo_url%"=="" (
    echo ERROR: No ingresaste ninguna URL
    pause
    exit /b 1
)

echo.
echo [5/6] Configurando repositorio remoto...
git remote remove origin 2>nul
git remote add origin %repo_url%

echo.
echo [6/6] Subiendo archivos a GitHub...
git branch -M main
git push -u origin main

echo.
echo ========================================
echo ¡LISTO! Tus archivos han sido subidos a GitHub
echo ========================================
echo.
echo Visita tu repositorio en: %repo_url%
echo.
pause
