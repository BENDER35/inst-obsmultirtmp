#!/bin/bash
# ==============================================================================
# Script de configuración básica de OBS Studio y aplicación del plugin obs-multirtmp en Linux
# ==============================================================================

set -e

echo "========================================================================="
echo "Creando directorio de configuración básica de OBS..."
echo "========================================================================="
CONFIG_DIR="$HOME/.config/obs-studio/basic"
mkdir -p "$CONFIG_DIR"

cat > "$CONFIG_DIR/basic.ini" << 'EOF'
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

echo "Archivo basic.ini creado con configuraciones básicas."

echo "========================================================================="
echo "Verificando la presencia del plugin obs-multirtmp en la carpeta de plugins..."
echo "========================================================================="
PLUGIN_DIR="$HOME/.config/obs-studio/plugins"
if [ ! -d "$PLUGIN_DIR" ]; then
    mkdir -p "$PLUGIN_DIR"
fi

if [ ! -f "$PLUGIN_DIR/obs-multirtmp-2.0.0.so" ]; then
    echo "El plugin obs-multirtmp no se encuentra en la carpeta de plugins."
    echo "Por favor, descárgalo e instálalo manualmente o ejecuta el script de instalación."
else
    echo "El plugin obs-multirtmp ya está disponible en la carpeta de plugins."
fi

echo "========================================================================="
echo "Pasos manuales posteriores:"
echo "1. Abre OBS Studio."
echo "2. Añade una fuente (ej. Captura de pantalla) o un dispositivo de captura."
echo "3. Haz clic derecho sobre la fuente -> Filters (Filtros)."
echo "4. Haz clic en el signo '+' y selecciona 'obs-multirtmp'."
echo "5. Configura los parámetros del filtro según sea necesario."
echo "========================================================================="

# No es posible agregar el filtro automáticamente desde la línea de comandos
# porque la API de OBS no está expuesta aquí, pero el script configura los
; ajustes básicos y recuerda al usuario los pasos.