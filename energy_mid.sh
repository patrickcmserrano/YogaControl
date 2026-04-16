#!/bin/bash
# Script de perfil EQUILIBRADO (Versão Persistente)

REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_UID=$(id -u "$REAL_USER")

# Seta o daemon para balanced primeiro
powerprofilesctl set balanced 2>/dev/null

# Seta EPP para balance_power (Equilíbrio frio)
for file in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
    echo "balance_power" | sudo tee "$file" > /dev/null
done

# Desativa Turbo e limita a 70% (Evita o pico de calor)
echo 1 | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/null
echo 70 | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct > /dev/null

# Notificação rápida
sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_UID"/bus \
    notify-send -t 1000 "Energia: EQUILIBRADO (1.8GHz)"
