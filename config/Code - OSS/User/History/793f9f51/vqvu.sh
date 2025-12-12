#!/bin/bash

# Borrar carpeta de keyd y recrear default.conf sin pedir sudo
rm -r /etc/keyd/ 2>/dev/null
mkdir -p /etc/keyd/

tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

[main]
# Teclas normales, sin sonidos
EOF

systemctl restart keyd
