#!/bin/bash

# Script de alternância de energia CORRIGIDO

PERFIL_ECONOMIA="power"
PERFIL_EQUILIBRADO="balance_performance"

# 1. Detecta Usuário Real para Notificações
REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_UID=$(id -u "$REAL_USER")

# 2. Lê o estado atual (EPP)
EPP_ATUAL=$(cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference)

if [ "$EPP_ATUAL" == "$PERFIL_ECONOMIA" ]; then
    # --- MUDANDO PARA PERFORMANCE ---
    NOVO_EPP="$PERFIL_EQUILIBRADO"
    LAPMODE=0
    PLATFORM="performance"
    LIMIT=100
    TURBO=0
    TITULO="PERFORMANCE (CPU Total)"
    ICONE="battery-full"
else
    # --- MUDANDO PARA ECONOMIA (800MHz) ---
    NOVO_EPP="$PERFIL_ECONOMIA"
    LAPMODE=1
    PLATFORM="low-power"
    LIMIT=30
    TURBO=1
    TITULO="ECONOMIA (800MHz)"
    ICONE="battery-low"
fi

# 3. Aplica as configurações usando tee para evitar erros de permissão/busy
for file in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
    echo "$NOVO_EPP" | sudo tee "$file" > /dev/null 2>&1
done

# Aplica Limite de Performance (O que realmente trava em 800MHz)
echo "$LIMIT" | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct > /dev/null
echo "$TURBO" | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/null

# 4. Sensor de Colo (LAPMODE)
if [ -f /sys/devices/platform/thinkpad_acpi/dytc_lapmode ]; then
    echo "$LAPMODE" | sudo tee /sys/devices/platform/thinkpad_acpi/dytc_lapmode > /dev/null
fi

# 5. Perfil da plataforma firmware
if [ -f /sys/firmware/acpi/platform_profile ]; then
    echo "$PLATFORM" | sudo tee /sys/firmware/acpi/platform_profile > /dev/null
fi

# 6. Notificação
if command -v notify-send > /dev/null; then
    sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_UID"/bus \
        /usr/bin/notify-send -i "$ICONE" "Energia: $TITULO" "Configurações aplicadas."
fi

echo "Modo aplicado: $TITULO"
grep . /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference /sys/devices/system/cpu/intel_pstate/max_perf_pct
