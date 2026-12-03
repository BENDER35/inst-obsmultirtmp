@echo off
rem ==============================================================================
rem Script de configuración básica de OBS Studio y aplicación del plugin obs-multirtmp en Windows
rem ==============================================================================

echo.
echo ============================================================================
echo Configurando OBS Studio...
echo ============================================================================

rem Ruta al archivo de configuración de OBS (puede variar según la versión y arquitectura)
set OBS_CONFIG_DIR=%APPDATA%\obs-studio\basic
if not exist "%OBS_CONFIG_DIR%" mkdir "%OBS_CONFIG_DIR%"

rem Crear o sobrescribir el archivo basic.ini con configuraciones básicas
cat > "%OBS_CONFIG_DIR%\basic.ini" << 'EOF'
[basic]
; Configuración de resolución y tasa de frames
obs_allow_upscale=1
obs_output_format=6 ; 6 = MKV, 0 = FLV (elige el que prefieras)
obs_video_width=1920
obs_video_height=1080
obs_fps=30
obs_video_bitrate=6000
obs_audio_bitrate=160
EOF

echo Archivo basic.ini creado con configuraciones básicas.

rem Verificar que el plugin obs-multirtmp está en la carpeta de plugins
set OBS_PLUGINS_DIR=%APPDATA%\obs-studio\studio\plugins
if not exist "%OBS_PLUGINS_DIR%" (
    echo Creando directorio de plugins...
    mkdir "%OBS_PLUGINS_DIR%"
)

rem El script no puede añadir el filtro automáticamente porque OBS no expone su API desde lote,
rem pero muestra instrucciones al usuario.
echo.
echo ============================================================================
echo Pasos manuales posteriores:
echo 1. Abre OBS Studio.
echo 2. Añade una fuente (ej. Captura de pantalla) o un dispositivo de captura.
echo 3. Haz clic derecho sobre la fuente -> Filters (Filtros).
echo 4. Haz clic en el signo "+" y selecciona "obs-multirtmp".
echo 5. Configura los parámetros del filtro según sea necesario.
echo ============================================================================

pause