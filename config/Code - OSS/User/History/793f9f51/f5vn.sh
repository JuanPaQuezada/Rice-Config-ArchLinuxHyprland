#!/bin/bash

# Eliminar carpeta de keyd (limpia todas configuraciones)
rm -r /etc/keyd/ 2>/dev/null
mkdir -p /etc/keyd/

# Crear default.conf con sonido de máquina de escribir
tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

[main]
a-z = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
A-Z = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
0-9 = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
space = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
enter = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
backspace = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
tab = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
- = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
= = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
[ = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
] = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
; = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
' = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
, = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
. = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
/ = macro(a: exec paplay /home/juanpa/Downloads/corto1.wav)
EOF

# Reiniciar keyd para aplicar cambios
systemctl restart keyd
