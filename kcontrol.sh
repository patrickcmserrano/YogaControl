#!/bin/bash
# ThinkPad Control Panel - Versão DASHBOARD (YAD)

DIR="/home/patricks/scripts"

yad --title="Painel ThinkPad Yoga" \
    --window-icon="preferences-system-power-management" \
    --form --columns=2 --fixed --width=450 --separator=" " \
    --text="<b>Controle de Hardware Instantâneo</b>" \
    --field="🚀 Performance:BTN" "sudo $DIR/toggle_energy.sh" \
    --field="🔋 Equilibrado:BTN" "sudo $DIR/energy_mid.sh" \
    --field="📉 Economia:BTN" "sudo $DIR/toggle_energy.sh" \
    --field="🔇 Ventoinha ZERO:BTN" "sudo $DIR/fan-toggle.sh 0" \
    --field="🌬️ Ventoinha MÉDIA:BTN" "sudo $DIR/fan-toggle.sh 4" \
    --field="🌪️ Ventoinha MÁXIMA:BTN" "sudo $DIR/fan-toggle.sh full-speed" \
    --field="🔄 Ventoinha AUTO:BTN" "sudo $DIR/fan-toggle.sh auto" \
    --field="🔒 MODO 4G:BTN" "sudo $DIR/lock_data.sh" \
    --field="🔓 MODO WIFI:BTN" "sudo $DIR/unlock_data.sh" \
    --button="Sair:1" --no-buttons \
    --on-top
