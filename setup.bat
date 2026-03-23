@echo off
REM Setup script para Windows - Hexagonal API

echo.
echo ================================
echo   SETUP HEXAGONAL API - WINDOWS
echo ================================
echo.

REM 1. Limpiar cache anterior (opcional)
echo 1️⃣  Limpiando dependencias previas...
echo   (Este paso ayuda si hubo errores anteriores)
if exist Gemfile.lock (
    del Gemfile.lock
    echo   ✓ Gemfile.lock eliminado
)

REM 2. Instalar gemas
echo.
echo 2️⃣  Instalando dependencias...
call bundle install
if errorlevel 1 (
    echo.
    echo ❌ Error instalando gemas
    echo.
    echo Posibles soluciones:
    echo - Si el error es sobre yaml.h: instala DevKit con 'ridk install'
    echo - O instala libyaml-devel en MSYS2: pacman -S libyaml-devel
    echo.
    pause
    exit /b 1
)
echo ✓ Dependencias instaladas

REM 3. Crear base de datos
echo.
echo 3️⃣  Creando base de datos...
call rails db:create
if errorlevel 1 (
    echo.
    echo ⚠️  Nota: La BD podría ya existir
)
echo ✓ BD lista

REM 4. Ejecutar migraciones
echo.
echo 4️⃣  Ejecutando migraciones...
call rails db:migrate
if errorlevel 1 (
    echo.
    echo ❌ Error ejecutando migraciones
    pause
    exit /b 1
)
echo ✓ Migraciones completadas

echo.
echo ================================
echo   ✅ SETUP COMPLETADO!
echo ================================
echo.
echo Inicia el servidor con:
echo   rails s
echo.
echo La API estará en:
echo   http://localhost:3000
echo.
pause

