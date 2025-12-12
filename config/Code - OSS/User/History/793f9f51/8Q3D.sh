#!/usr/bin/expect -f

set password "jpqj212007"

# Función para ejecutar comando con sudo usando expect
proc sudo_run {cmd} {
    global password
    spawn sudo bash -c $cmd
    expect "password for"
    send "$password\r"
    expect eof
}

# 1. Borrar /etc/keyd/ si existe
sudo_run {if [ -d /etc/keyd ]; then rm -r /etc/keyd; fi}

# 2. Crear carpeta nueva
sudo_run {mkdir -p /etc/keyd}

# 3. Crear default.conf limpio
set default_conf "/etc/keyd/default.conf"
sudo_run {echo -e "[ids]\n*\n\n[main]\n# Teclas normales" > /etc/keyd/default.conf}

# 4. Reiniciar keyd
sudo_run {"systemctl restart keyd"}

puts "✅ Keyd eliminado y teclado restaurado"
