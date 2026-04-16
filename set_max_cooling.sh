#!/bin/bash

# Este script tenta habilitar o controle manual da ventoinha no ThinkPad
# e forçar o nível 7 (máxima performance de resfriamento).
# Execute com sudo!

# 1. Habilitar o controle de ventoinha no driver thinkpad_acpi
if [ ! -f /etc/modprobe.d/thinkpad_acpi.conf ]; then
    echo "Habilitando fan_control no driver thinkpad_acpi..."
    echo "options thinkpad_acpi fan_control=1" | sudo tee /etc/modprobe.d/thinkpad_acpi.conf
    echo "Módulo configurado. Você precisará reiniciar ou recarregar o módulo (sudo rmmod thinkpad_acpi && sudo modprobe thinkpad_acpi)."
fi

# 2. Tenta forçar a ventoinha no máximo (level 7)
if [ -f /proc/acpi/ibm/fan ]; then
    echo "Forçando ventoinha para level 7 (Máxima)..."
    echo level 7 | sudo tee /proc/acpi/ibm/fan
    echo "Status atual da ventoinha:"
    cat /proc/acpi/ibm/fan
else
    echo "Erro: /proc/acpi/ibm/fan não encontrado. Verifique se o driver thinkpad_acpi está carregado."
fi

# 3. Mudar o perfil de energia para performance
if command -v powerprofilesctl > /dev/null; then
    echo "Mudando perfil de energia para performance..."
    powerprofilesctl set performance
fi
