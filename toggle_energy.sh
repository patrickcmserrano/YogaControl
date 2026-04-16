#!/bin/bash
# Script de alternância de energia (Versão Persistente)

PERFIL_ECONOMIA="power"
PERFIL_EQUILIBRADO="balance_performance"
REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_UID=$(id -u "$REAL_USER")

EPP_ATUAL=$(cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference)

if [ "$EPP_ATUAL" == "$PERFIL_ECONOMIA" ]; then
    # --- MUDANDO PARA PERFORMANCE ---
    powerprofilesctl set performance 2>/dev/null
    NOVO_EPP="$PERFIL_EQUILIBRADO"
    LIMIT=100
    TURBO=0
    TITULO="PERFORMANCE"
else
    # --- MUDANDO PARA ECONOMIA (800MHz) ---
    powerprofilesctl set power-saver 2>/dev/null
    NOVO_EPP="$PERFIL_ECONOMIA"
    LIMIT=30
    TURBO=1
    TITULO="ECONOMIA (800MHz)"
fi

# Aplica EPP e limites forçando o daemon a aceitar
for file in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
    echo "$NOVO_EPP" | sudo tee "$file" > /dev/null
done

echo "$LIMIT" | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct > /dev/null
echo "$TURBO" | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/null

# Notificação rápida
sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_UID"/bus \
    notify-send -t 1000 "Energia: $TITULO"
