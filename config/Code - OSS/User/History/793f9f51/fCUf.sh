#!/bin/bash

# ----------------------------
# 1. Configurar NOPASSWD
# ----------------------------

# Verifica si la línea ya existe en sudoers
grep -q "juanpa ALL=(ALL) NOPASSWD: /bin/rm, /usr/bin/tee, /bin/systemctl" /etc/sudoers
if [ $? -ne 0 ]; then
    echo "juanpa ALL=(ALL) NOPASSWD: /bin/rm, /usr/bin/tee, /bin/systemctl" | sudo EDITOR='tee -a' visudo
fi

# ----------------------------
# 2. Restaurar teclado
# ----------------------------

sudo rm -r /etc/keyd/ 2>/dev/null
sudo mkdir -p /etc/keyd/

sudo tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*

[main]
# Teclas normales
EOF

sudo systemctl restart keyd

echo "✅ Teclado restaurado y NOPASSWD configurado para tu usuario"
