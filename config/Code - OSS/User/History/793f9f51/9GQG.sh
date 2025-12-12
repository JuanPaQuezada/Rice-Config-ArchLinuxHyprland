#!/bin/bash

# Detener keyd mientras limpiamos
systemctl stop keyd

# Eliminar carpeta de configuración de keyd
rm -r /etc/keyd/ 2>/dev/null

# Crear carpeta vacía para keyd
mkdir -p /etc/keyd/

# Crear default.conf limpio (sin sonidos, sin remapeos)
tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

[main]
# Todas las teclas funcionan normalmente
EOF

# Iniciar keyd de nuevo
systemctl start keyd
