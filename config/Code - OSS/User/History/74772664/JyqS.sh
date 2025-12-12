#!/bin/bash

# Revisa si se pasó un archivo como argumento
if [ -z "$1" ]; then
    echo "Uso: ./run_cpp.sh archivo.cpp"
    exit 1
fi

FILE="$1"
BASENAME="${FILE%.*}"

# Compilar
g++ "$FILE" -o "$BASENAME"

# Ejecutar en Kitty (o cambia por Alacritty, etc.) y mantener ventana abierta
kitty --hold -e "./$BASENAME"
