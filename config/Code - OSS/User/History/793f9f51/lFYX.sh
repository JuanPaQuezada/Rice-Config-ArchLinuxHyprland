#!/bin/bash

# Eliminar carpeta de keyd (limpia todas configuraciones)
rm -r /etc/keyd/ 2>/dev/null
mkdir -p /etc/keyd/

# Crear default.conf con sonido de máquina de escribir
tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

EOF

# Reiniciar keyd para aplicar cambios
systemctl restart keyd
