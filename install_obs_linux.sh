#!/bin/bash
# ==============================================================================
# Script de instalación automática de OBS Studio y plugin obs-multirtmp en Linux
# ==============================================================================

set -e

echo "========================================================================="
echo "Actualizando lista de paquetes..."
echo "========================================================================="
sudo apt-get update

echo "========================================================================="
echo "Instalando OBS Studio..."
echo "========================================================================="
sudo apt-get install -y obs-studio

echo "========================================================================="
echo "Creando directorio de plugins de OBS si no existe..."
echo "========================================================================="
PLUGIN_DIR="$HOME/.config/obs-studio/plugins"
mkdir -p "$PLUGIN_DIR"

echo "========================================================================="
echo "Descargando plugin obs-multirtmp..."
echo "========================================================================="
PLUGIN_URL="https://github.com/multirtmp/obs-multirtmp/releases/download/v2.0.0/obs-multirtmp-2.0.0.so"
PLUGIN_FILE="obs-multirtmp-2.0.0.so"

curl -L -o "$PLUGIN_FILE" "$PLUGIN_URL"

echo "========================================================================="
echo "Instalando plugin obs-multirtmp..."
echo "========================================================================="
cp "$PLUGIN_FILE" "$PLUGIN_DIR/$PLUGIN_FILE"

echo "========================================================================="
echo "Instalación completada."
echo "Por favor, reinicia OBS Studio para activar el plugin."
echo "========================================================================="

# Limpiar archivo descargado (opcional)
rm -f "$PLUGIN_FILE"