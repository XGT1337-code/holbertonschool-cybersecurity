#!/bin/bash
cp "$1" "$1.bak"
rest=$(grep -viE '^\s*#?\s*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)\b' "$1")
printf '%s\n' "PermitRootLogin no" "PasswordAuthentication no" "PubkeyAuthentication yes" "$rest" > "$1"
if sshd -t -f "$1"; then
    systemctl reload ssh
else
    cp "$1.bak" "$1"
    exit 1
fi
