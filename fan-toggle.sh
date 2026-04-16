#!/bin/bash

# Este script alterna entre o modo de ventoinha máximo e o automático no ThinkPad.
# Ele detecta o usuário logado para enviar notificações corretamente.

# Detecta o usuário real (mesmo rodando com sudo)
REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_ID=$(id -u "$REAL_USER")

# Função para enviar notificação como o usuário logado
function send_notification() {
    sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_ID"/bus notify-send "$1" "$2" -i "$3"
}

# Verifica o estado atual da ventoinha
CURRENT_LEVEL=$(grep "level:" /proc/acpi/ibm/fan | awk '{print $2}')

if [ "$CURRENT_LEVEL" == "auto" ]; then
    echo "Habilitando resfriamento máximo (full-speed)..."
    echo level full-speed | sudo tee /proc/acpi/ibm/fan > /dev/null
    send_notification "Ventoinha: MÁXIMO" "Seu PC agora está no modo Gelo Total." "weather-clear-night"
else
    echo "Voltando para o modo automático (BIOS)..."
    echo level auto | sudo tee /proc/acpi/ibm/fan > /dev/null
    send_notification "Ventoinha: AUTOMÁTICO" "O sistema voltou a controlar a ventoinha." "weather-few-clouds"
fi

echo "Status atual da ventoinha:"
cat /proc/acpi/ibm/fan | grep -E "speed|level"
