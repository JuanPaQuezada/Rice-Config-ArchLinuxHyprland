#!/usr/bin/expect -f

# ----------------------------
# Configura tu contraseña aquí
# ----------------------------
set password "jpqj212007"

# ----------------------------
# Comandos a ejecutar con sudo
# ----------------------------
set comandos {
    "rm -r /etc/keyd/"
    "mkdir -p /etc/keyd/"
    "tee /etc/keyd/default.conf > /dev/null <<EOF
[ids]
*
[main]
# Teclas normales
EOF"
    "systemctl restart keyd"
}

# Ejecutar cada comando
foreach cmd $comandos {
    spawn sudo bash -c $cmd
    expect "password for"
    send "$password\r"
    expect eof
}

puts "✅ Keyd eliminado y teclado restaurado"
