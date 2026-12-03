@echo off
rem ==============================================================================
rem Script de instalación automática de OBS Studio y plugin obs-multirtmp en Windows
rem ==============================================================================

echo.
echo ============================================================================
echo Instalando OBS Studio...
echo ============================================================================

rem Definir variables
set OBS_INSTALLER="obs-studio-30.0.2-installer.exe"
set OBS_URL="https://obsproject.com/download/obs-studio-30.0.2-installer.exe"

rem Descargar instalador de OBS Studio
echo Descargando instalador de OBS Studio...
curl -L -o "%OBS_INSTALLER%" "%OBS_URL%"

rem Ejecutar instalación silenciosa (msi)
echo Ejecutando instalación silenciosa de OBS Studio...
start /wait "%OBS_INSTALLER%" /quiet /norestart

rem Esperar a que la instalación termine
timeout /t 5 /nobreak > nul

rem Definir directorio de plugins de OBS (puede variar según versión y arquitectura)
set OBS_PLUGINS_DIR=%APPDATA%\obs-studio\studio\plugins
rem Si no existe, intentar en Program Files
if not exist "%OBS_PLUGINS_DIR%" (
    set OBS_PLUGINS_DIR="C:\Program Files\obs-studio\studio\plugins"
)

echo Creando directorio de plugins si no existe...
if not exist "%OBS_PLUGINS_DIR%" mkdir "%OBS_PLUGINS_DIR%"

rem Descargar plugin obs-multirtmp
echo Descargando plugin obs-multirtmp...
set MULTIRTMP_PLUGIN="obs-multirtmp-2.0.0.obsplugin"
set MULTIRTMP_URL="https://github.com/multirtmp/obs-multirtmp/releases/download/v2.0.0/obs-multirtmp-2.0.0.obsplugin"

curl -L -o "%MULTIRTMP_PLUGIN%" "%MULTIRTMP_URL%"

rem Copiar plugin al directorio de plugins de OBS
echo Copiando plugin a la carpeta de OBS...
copy "%MULTIRTMP_PLUGIN%" "%OBS_PLUGINS_DIR%\%MULTIRTMP_PLUGIN%"

echo.
echo ============================================================================
echo Instalación completada.
echo OBS Studio debería aparecer en el menú Inicio.
echo El plugin obs-multiertmp se ha colocado en:%OBS_PLUGINS_DIR%
echo Por favor, reinicia OBS Studio para activar el plugin.
echo ============================================================================

rem Limpiar archivos temporales (opcional)
del "%OBS_INSTALLER%"
del "%MULTIRTMP_PLUGIN%"

pause