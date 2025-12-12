#!/bin/bash

# Eliminar configuración actual de keyd
sudo rm -r /etc/keyd/ 2>/dev/null

# Crear carpeta nueva de configuración
sudo mkdir -p /etc/keyd/

# Crear un default.conf limpio (todas las teclas normales)
sudo tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

[main]
# Teclas normales
EOF

# Reiniciar keyd
sudo systemctl restart keyd

echo "Teclado restaurado al funcionamiento normal ✅"
