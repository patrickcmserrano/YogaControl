#!/bin/bash

# Script para proteger seus dados moveis (Modo 4G)

echo "--- PROTEGENDO SEUS DADOS ---"

# 1. Para todos os containers Docker
if command -v docker > /dev/null; then
    echo "Parando containers Docker..."
    sudo docker stop $(sudo docker ps -q) 2>/dev/null
    sudo systemctl stop docker.socket docker
fi

# 2. Para o Waydroid
if command -v waydroid > /dev/null; then
    echo "Parando Waydroid..."
    waydroid session stop 2>/dev/null
    sudo waydroid container stop 2>/dev/null
fi

# 3. Desativa atualizacoes automaticas do APT
echo "Bloqueando atualizacoes do sistema..."
sudo systemctl stop unattended-upgrades

# 4. Mata processos pesados (opcional, remova se preferir)
# echo "Fechando Telegram..."
# pkill Telegram

echo "--- DADOS PROTEGIDOS ---"
echo "Containers Docker parados e atualizações bloqueadas."
echo "Lembre-se de fechar abas de video no Brave!"
