#!/bin/bash
# Script para voltar ao modo Wi-Fi (Desbloquear)

echo "--- REATIVANDO SERVIÇOS ---"

# 1. Reativa o Docker
sudo systemctl start docker.socket docker
echo "Docker reativado."

# 2. Reativa o Waydroid (opcional, ele inicia sob demanda)
# sudo waydroid container start

# 3. Reativa atualizações automáticas
sudo systemctl start unattended-upgrades

echo "Sistema pronto para Wi-Fi ilimitado!"
