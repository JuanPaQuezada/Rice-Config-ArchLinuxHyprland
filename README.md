# 🐧 Arch Linux Hyprland Rice – Dotfiles

Este repositorio contiene mi **configuración de mi rice en Arch Linux con Hyprland**, enfocada en productividad, estética minimalista y rendimiento del sistema.

Está pensado como:
- 📦 Backup de configuración
- 🔁 Reinstalación rápida del sistema
- 💼 Portafolio técnico (Linux / Dev)

---
<img width="1908" height="1074" alt="image" src="https://github.com/user-attachments/assets/f054bdf8-b774-4257-b65f-99dfdc1d7414" />

## ✨ Qué incluye

- ⚙️ **Hyprland** (gestor de ventanas Wayland)
- 📊 **Waybar** (barra de estado)
- 🖥️ **Kitty** (terminal)
- 📝 **Neovim** (configuración personalizada)
- 🎨 Temas, keybindings y scripts
- 📦 Listas de paquetes:
  - `pacman-packages.txt`
  - `aur-packages.txt`
- 🔧 Script de instalación automática (`install.sh`)

---

<img width="1910" height="1074" alt="image" src="https://github.com/user-attachments/assets/beb7894a-416d-4757-9524-3abd88d51267" />


---

## ⚠️ Advertencia de seguridad (IMPORTANTE)

Este repositorio **NO incluye** deliberadamente:

- `/etc`
- configuraciones de red (WiFi / NetworkManager)
- claves SSH
- tokens
- contraseñas
- datos personales

👉 **Si algo requiere permisos `sudo` para copiarse, NO pertenece a este repositorio público.**

Este enfoque sigue buenas prácticas de seguridad y privacidad.

---

## 🚀 Instalación (bajo tu propia responsabilidad)

> ⚠️ Este script está pensado para **Arch Linux limpio**.

```bash
git clone https://github.com/JuanPaQuezada/Rice-Config-ArchLinuxHyprland.git
cd Rice-Config-ArchLinuxHyprland
chmod +x install.sh
./install.sh


## 📂 Estructura del repositorio

