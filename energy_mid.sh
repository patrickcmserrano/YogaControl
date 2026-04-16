#!/bin/bash

# Este script ativa o perfil INTERMEDIÁRIO de energia.
# Executar com sudo!

# 1. Tenta usar o powerprofilesctl se disponível (mais compatível)
if command -v powerprofilesctl > /dev/null; then
    powerprofilesctl set balanced
fi

# 2. Força EPP (balance_power) via tee para evitar erros de permissão
for file in /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference; do
    echo "balance_power" | sudo tee "$file" > /dev/null
done

# 3. Desativa o Lapmode (evita os 800MHz forçados)
if [ -f /sys/devices/platform/thinkpad_acpi/dytc_lapmode ]; then
    echo 0 | sudo tee /sys/devices/platform/thinkpad_acpi/dytc_lapmode > /dev/null
fi

# 4. Muda o perfil da plataforma firmware para equilibrado
if [ -f /sys/firmware/acpi/platform_profile ]; then
    echo "balanced" | sudo tee /sys/firmware/acpi/platform_profile > /dev/null
fi

# 5. Desativa o Turbo Boost
echo 1 | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/null

# 6. Limita a performance máxima a 70%
echo 70 | sudo tee /sys/devices/system/cpu/intel_pstate/max_perf_pct > /dev/null

# Notificação
REAL_USER=$(logname 2>/dev/null || echo $USER)
USER_UID=$(id -u "$REAL_USER")

if command -v notify-send > /dev/null; then
    sudo -u "$REAL_USER" DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/"$USER_UID"/bus \
        /usr/bin/notify-send -i "battery-good" "Energia: INTERMEDIÁRIO" "Performance equilibrada (Sem Turbo). O PC não vai fritar."
fi

echo "Perfil Intermediário Aplicado com Sucesso!"
grep . /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference /sys/devices/system/cpu/intel_pstate/no_turbo /sys/devices/system/cpu/intel_pstate/max_perf_pct
