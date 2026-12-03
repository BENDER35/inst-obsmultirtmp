# Guía Didáctica de Instalación de OBS Studio y obs-multirtmp

## Propósito

Esta guía explica paso a paso cómo instalar OBS Studio y el plugin obs-multrtmp en dos plataformas habituales: Windows y Linux. Los scripts incluidos automatizan la descarga, instalación y configuración para que el usuario no tenga que hacerlo manualmente.

## Contenido

- [Script para Windows](#script-para-windows)
- [Script para Linux](#script-para-linux)
- [Prerrequisitos](#prerrequisitos)
- [Pasos manuales complementarios](#pasos-manuales-complementarios)

---

## Script para Windows

### Descripción

El archivo `install_obs_windows.bat` realiza las siguientes acciones:

1. **Descarga el instalador** de OBS Studio desde la URL oficial.
2. **Ejecuta la instalación silenciosa** sin necesidad de intervención del usuario.
3. **Crea el directorio de plugins** de OBS si no existe (`%APPDATA%\obs-studio\studio\plugins` o `C:\Program Files\obs-studio\studio\plugins`).
4. **Descarga el plugin obs-multirtmp** como archivo `.obsplugin`.
5. **Copia el plugin** al directorio de plugins de OBS.

### Ejecución

1. Haz clic derecho sobre `install_obs_windows.bat` y selecciona **Ejecutar como administrador**.
2. Espera a que finalice el proceso (aparecerán mensajes de estado en la consola).
3. Reinicia OBS Studio. El plugin deberá aparecer en la lista de complementos.

### Personalización

- Modifica la variable `OBS_URL` si deseas instalar una versión concreta.
- Cambia `OBS_PLUGINS_DIR` si OBS está instalado en una ruta distinta.

---

## Script para Linux

### Descripción

El archivo `install_obs_linux.sh` ejecuta las siguientes tareas:

1. **Actualiza la lista de paquetes** (`apt-get update`).
2. **Instala OBS Studio** desde el repositorio oficial (`apt-get install obs-studio`).
3. **Crea el directorio de plugins** de usuario (`$HOME/.config/obs-studio/plugins`).
4. **Descarga el plugin obs-multirtmp** compilado (archivo `.so`).
5. **Copia el plugin** al directorio de plugins de OBS.

### Ejecución

1. Abre una terminal.
2. Otorga permisos de ejecución: `chmod +x install_obs_linux.sh`.
3. Ejecuta con superusuario: `sudo ./install_obs_linux.sh`.
4. Introduce tu contraseña cuando se te solicite.
5. Al finalizar, reinicia OBS Studio para activar el plugin.

### Compatibilidad

El script ha sido probado en distribuciones basadas en **Debian** y **Ubuntu**. En otras distribuciones (Fedora, Arch, etc.) habrá que adaptar los comandos del gestor de paquetes (por ejemplo, `dnf` o `pacman`).

---

## Prerrequisitos

### Windows

- Sistema operativo Windows 10 o superior.
- Conexión a Internet.
- **curl** debe estar disponible (incluido en Git for Windows o Windows 10 con WSL).
- Permisos de administrador para instalar software.

### Linux

- Distribución basadas en Debian/Ubuntu (o adaptación para otras).
- Permisos de `sudo` o raíz.
- Conexión a Internet.
- `curl` instalado (se instalará automáticamente si falta en la mayoría de las distros).

---

## Pasos manuales complementarios

Si los scripts fallan o deseas una instalación manual, sigue estos pasos:

### Windows manual

1. Ve a [obsproject.com/download](https://obsproject.com/download) y descarga el instalador de OBS Studio.
2. Ejecuta el instalador y sigue las instrucciones en pantalla.
3. Después de la instalación, abre la carpeta de instalación y navega a `...\\obs-studio\studio\plugins`.
4. Descarga el plugin obs-multirtmp desde su repositorio de GitHub (enlace en la sección de recursos).
5. Copia el archivo `.obsplugin` a la carpeta `plugins` anterior.
6. Reinicia OBS Studio.

### Linux manual

1. Agrega el repositorio de OBS:

   ```bash
   sudo add-apt-repository ppa:obsproject/obs-studio
   sudo apt-get update
   ```

2. Instala OBS Studio:

   ```bash
   sudo apt-get install -y obs-studio
   ```

3. Crea el directorio de plugins:

   ```bash
   mkdir -p $HOME/.config/obs-studio/plugins
   ```

4. Descarga el plugin:

   ```bash
   curl -L -o obs-multirtmp.so https://github.com/multirtmp/obs-multirtmp/releases/download/v2.0.0/obs-multirtmp-2.0.0.so
   ```

5. Copia el plugin:

   ```bash
   cp obs-multirtmp.so $HOME/.config/obs-studio/plugins/
   ```

6. Reinicia OBS Studio.

---

## Recursos adicionales

- **Sitio oficial de OBS Studio:** <https://obsproject.com/>
- **Repositorio de obs-multirtmp:** <https://github.com/multirtmp/obs-multirtmp>
- **Documentación de OBS:** <https://obsproject.com/docs>

---

*Esta guía está pensada para ser traducida y adaptada a distintos idiomas y entornos.*