#!/bin/bash
set -e

echo "==> Actualizando sistema..."
sudo pacman -Syu --noconfirm

echo "==> Instalando paquetes de pacman..."
sudo pacman -S --noconfirm --needed - < pacman-packages.txt

echo "==> Verificando si yay está instalado..."
if ! command -v yay &> /dev/null; then
    echo "==> Instalando yay (AUR helper)..."
    sudo pacman -S --noconfirm --needed git base-devel
    git clone https://aur.archlinux.org/yay.git /tmp/yay
    cd /tmp/yay
    makepkg -si --noconfirm
    cd -
fi

echo "==> Instalando paquetes desde AUR..."
yay -S --noconfirm --needed - < aur-packages.txt

echo "==> Restaurando configuraciones en ~/.config..."
mkdir -p ~/.config
cp -r config/* ~/.config/

echo "==> Restaurando configuraciones del HOME..."
cp -r home/.* ~ 2>/dev/null || true

echo "==> Restaurando /etc..."
sudo cp -r etc/* /etc/

echo "==> Proceso completado."
echo "Reinicia la sesión para aplicar cambios."
