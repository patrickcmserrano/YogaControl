#!/bin/bash
# Script de Configuração YogaControl

if [ "$EUID" -ne 0 ]; then
  echo "Por favor, execute como root (sudo ./setup_sudoers.sh)"
  exit
fi

USER_NAME=$(logname)
SCRIPTS_DIR="/home/$USER_NAME/scripts"

echo "Configurando sudoers para o usuário $USER_NAME..."

RULE="$USER_NAME ALL=(ALL) NOPASSWD: $SCRIPTS_DIR/toggle_energy.sh, $SCRIPTS_DIR/energy_mid.sh, $SCRIPTS_DIR/fan-toggle.sh, $SCRIPTS_DIR/lock_data.sh, $SCRIPTS_DIR/unlock_data.sh"

echo "$RULE" > /etc/sudoers.d/yogacontrol
chmod 440 /etc/sudoers.d/yogacontrol

echo "Instalando dependências gráficas..."
apt-get update && apt-get install -y yad kdialog

echo "✅ Configuração concluída! Reinicie o seu painel YogaControl."
