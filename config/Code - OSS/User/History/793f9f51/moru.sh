#!/bin/bash

# Detener keyd mientras limpiamos
systemctl stop keyd

# Eliminar carpeta de configuración de keyd
rm -r /etc/keyd/ 2>/dev/null

# Crear carpeta vacía para keyd
mkdir -p /etc/keyd/


