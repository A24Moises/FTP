#!/bin/bash
set -e

# FTP_USERS: lista de usuarios separados por espazos ou comas, formato usuario:contrasinal
# Exemplo: FTP_USERS="ana:ana eva:eva"
for entry in ${FTP_USERS//,/ }; do
    user="${entry%%:*}"
    pass="${entry#*:}"
    if [ -z "$user" ] || [ "$user" = "$entry" ]; then
        echo "Entrada non válida en FTP_USERS: '$entry' (espérase usuario:contrasinal)" >&2
        continue
    fi
    if ! id "$user" >/dev/null 2>&1; then
        useradd -M -d "/home/$user" -s /bin/bash "$user"
        echo "Usuario creado: $user"
    fi
    echo "$user:$pass" | chpasswd
done

install -d -o root -g root -m 755 /sauron
install -d -o ftp -g ftp -m 755 /sauron/subidas

exec "$@"
