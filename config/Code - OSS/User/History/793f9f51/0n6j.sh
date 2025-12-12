#!/usr/bin/env bash


set password "jpqj212007"

proc sudo_run {cmd} {
    global password
    spawn sudo bash -c $cmd
    expect "password for"
    send "$password\r"
    expect eof
}

# Sobrescribir default.conf con configuración limpia
sudo_run {echo "[ids]\n*\n\n[main]\n# Teclas normales" | tee /etc/keyd/default.conf > /dev/null}

# Reiniciar keyd
sudo_run {"systemctl restart keyd"}

puts "✅ Teclado restaurado y default.conf limpio"
