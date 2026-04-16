#!/bin/bash
# ThinkPad Control Center - Interface Gráfica KDE

DIR="/home/patricks/scripts"

CHOICE=$(kdialog --backtitle "ThinkPad Yoga Control" --title "Hardware & Energia" \
    --menu "Selecione um Perfil de Uso:" \
    "PERF" "🚀 Máxima Performance (3.7GHz)" \
    "MID"  "🔋 Equilibrado (1.8GHz - Frio)" \
    "POW"  "📉 Economia Extrema (800MHz)" \
    "FAN"  "❄️ Alternar Ventoinha (Auto/Full)" \
    "LOCK" "🔒 MODO 4G (Bloquear Docker/Dados)" \
    "OPEN" "🔓 MODO WIFI (Liberar Tudo)" \
    2> /dev/null)

case $CHOICE in
    PERF)
        # Se já estiver em power, o toggle vira performance. 
        # Vou forçar o toggle para garantir.
        pkexec $DIR/toggle_energy.sh
        ;;
    MID)
        pkexec $DIR/energy_mid.sh
        ;;
    POW)
        # Força o modo economia no toggle
        pkexec $DIR/toggle_energy.sh
        ;;
    FAN)
        pkexec $DIR/fan-toggle.sh
        ;;
    LOCK)
        pkexec $DIR/lock_data.sh
        ;;
    OPEN)
        pkexec $DIR/unlock_data.sh
        ;;
esac
