@echo off
echo ========================================
echo CONFIGURAR GIT - NOMBRE Y EMAIL
echo ========================================
echo.
echo Git necesita saber quien eres para registrar tus cambios.
echo Esta informacion aparecera en tus commits de GitHub.
echo.

set /p nombre="Ingresa tu nombre completo: "
set /p email="Ingresa tu email (puede ser de GitHub): "

if "%nombre%"=="" (
    echo ERROR: Debes ingresar tu nombre
    pause
    exit /b 1
)

if "%email%"=="" (
    echo ERROR: Debes ingresar tu email
    pause
    exit /b 1
)

echo.
echo Configurando Git...
git config --global user.name "%nombre%"
git config --global user.email "%email%"

echo.
echo ========================================
echo CONFIGURACION COMPLETADA
echo ========================================
echo.
echo Nombre: Daniela 
echo Email: danielaab@gmail.com
echo.
echo Ahora puedes ejecutar: subir_a_github.bat
echo.
pause
