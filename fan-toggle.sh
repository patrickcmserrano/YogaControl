#!/bin/bash
# Controle de Ventoinha ThinkPad (Níveis)

LEVEL=$1
REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_ID=$(id -u "$REAL_USER")

function send_notification() {
    sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_ID"/bus notify-send -t 1500 "Ventoinha: $1" "$2"
}

if [ -z "$LEVEL" ]; then
    # Se não passar nada, alterna entre Auto e Full (comportamento antigo)
    CURRENT=$(grep "level:" /proc/acpi/ibm/fan | awk '{print $2}')
    if [ "$CURRENT" == "auto" ]; then LEVEL="full-speed"; else LEVEL="auto"; fi
fi

echo "level $LEVEL" | sudo tee /proc/acpi/ibm/fan > /dev/null

case $LEVEL in
    auto)       send_notification "AUTOMÁTICO" "O sistema voltou a controlar." ;;
    full-speed) send_notification "MÁXIMO" "Resfriamento total ativado." ;;
    [1-7])      send_notification "NÍVEL $LEVEL" "Velocidade fixa definida." ;;
esac

echo "Status: $(grep -E 'speed|level' /proc/acpi/ibm/fan | xargs)"
