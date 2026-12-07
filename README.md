# OBS Studio y Plugin obs-multirtmp - Guía de Instalación

## Español

Este repositorio contiene scripts automatizados para instalar **OBS Studio** y el plugin **obs-multirtmp** en los sistemas operativos **Windows** y **Linux**.

### Scripts disponibles

- **Windows:** `install_obs_windows.bat` — Descarga e instala la última versión de OBS Studio desde el sitio oficial y coloca el plugin obs-multirtmp en la carpeta de plugins.
- **Linux:** `install_obs_linux.sh` — Agrega el repositorio oficial de OBS, instala `obs-studio` mediante `apt` y copia el plugin compilado a `~/.config/obs-studio/plugins/`.

### Instrucciones de uso

1. **Windows**
   - Ejecuta el script `install_obs_windows.bat` como **administrador**.
   - El script descargará el instalador de OBS, realizará una instalación silenciosa y copiará el plugin a `%APPDATA%\obs-studio\studio\plugins\`.
   - Reinicia OBS Studio para que el plugin aparezca en la lista.

2. **Linux**
   - Ejecuta el script `install_obs_linux.sh` con permisos de superusuario (`sudo`).
   - El script actualizará los repositorios, instalará OBS Studio y colocará el plugin en `~/.config/obs-studio/plugins/`.
   - Reinicia OBS Studio para activar el plugin.

### Notos

- Asegúrate de tener conexión a Internet antes de ejecutar los scripts.
- En Windows, el script asume que curl está disponible (incluido en Git for Windows).
- En Linux, el script ha sido probado en distribuciones basadas en Debian/Ubuntu. Para otras distribuciones, adapta el gestor de paquetes correspondiente.

---

## English

This repository contains automated scripts to install **OBS Studio** and the **obs-multirtmp** plugin on **Windows** and **Linux** operating systems.

### Available Scripts

- **Windows:** `install_obs_windows.bat` — Downloads and installs the latest OBS Studio from the official site and places the obs-multirtmp plugin in the plugins folder.
- **Linux:** `install_obs_linux.sh` — Adds the official OBS repository, installs `obs-studio` via `apt`, and copies the compiled plugin to `~/.config/obs-studio/plugins/`.

### Usage Instructions

1. **Windows**
   - Run the `install_obs_windows.bat` script as **Administrator**.
   - The script will download the OBS installer, perform a silent installation, and copy the obs-multirtmp plugin to `%APPDATA%\obs-studio\studio\plugins\`.
   - Restart OBS Studio so the plugin appears in the list.

2. **Linux**
   - Run the `install_obs_linux.sh` script with superuser privileges (`sudo`).
   - The script will update repositories, install OBS Studio, and place the plugin in `~/.config/obs-studio/plugins/`.
   - Restart OBS Studio to activate the plugin.

### Notes

- Ensure you have an Internet connection before running the scripts.
- On Windows, the script assumes `curl` is available (included with Git for Windows).
- On Linux, the script has been tested on Debian/Ubuntu-based distributions. For other distributions, adapt the package manager accordingly.

---

## Bable (Asturianu)

Esta llingüe asturiana ye la tercera opción pa questa guía. El propósmu de xuntar tres llingües ye facilitar la comprensión a usuarios de distintu orixe.

### Asturianu

Este repositorio tien guiones automatizados pa instalar **OBS Studio** y el plugin **obs-multirtmp** en **Windows** y **Linux**.

### Scripts disponibles

- **Windows:** `install_obs_windows.bat` — Descarga e instala la última versión de OBS Studio del sitiu oficial y coloca'l plugin obs-multirtmp na carpeta de plugins.
- **Linux:** `install_obs_linux.sh` — Añade el repositoriu oficial de OBS, instala `obs-studio` mediante `apt` y copia'l plugin compuestu a `~/.config/obs-studio/plugins/`.

### Instruiciones d'uso

1. **Windows**
   - Ejecuta el guión `install_obs_windows.bat` como **administrador**.
   - El guión descargará'l instalador de OBS, realizará una instalación silenciosa y copiará'l plugin a `%APPDATA%\obs-studio\studio\plugins\`.
   - Reinicia'l OBS Studio pa que'l plugin'aparrezna na llista.

2. **Linux**
   - Ejecuta'l guión `install_obs_linux.sh` colos privilexios de superusuariu (`sudo`).
   - El guión actualizará los repositorios,'installalará OBS Studio y colocará'l plugin en `~/.config/obs-studio/plugins/`.
   - Reinicia'l OBS Studio pa ativar'l plugin.

### Comentarios

- Asurése de tener conexión a Internet antes d'ecutar los guiones.
- En Windows,'l guión presume que `curl` ye dientro (incluso en Git for Windows).
- En Linux,'l guión yeproba en distribuciones basaes n Debian/Ubuntu. Pa otres distribuciones, adapte'l gestor de paqueteri correspondient.

---
*Esta guía ye multilingüe pa mayor accesidá.*


## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.
