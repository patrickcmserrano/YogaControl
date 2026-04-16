#!/bin/bash

LOGFILE="$HOME/.rotate_screen.log"
LOCKFILE="/tmp/rotate_screen.lock"

# Garante instância única
if [ -e "$LOCKFILE" ]; then
    PID=$(cat "$LOCKFILE")
    if kill -0 "$PID" 2>/dev/null; then
        echo "Script is already running (PID $PID)."
        exit 1
    fi
fi
echo $$ > "$LOCKFILE"

# O systemd gerencia a instância única, então não precisamos de lockfile
# Mas vamos garantir que as variáveis de ambiente necessárias estejam configuradas
export DISPLAY=${DISPLAY:-:0}
export DBUS_SESSION_BUS_ADDRESS=${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}

echo "Script started at $(date)" >> "$LOGFILE"

function monitor_sensor_loop() {
    # monitor-sensor roda em background e reporta mudanças
    # usaremos stdbuf para evitar buffering de saída
    stdbuf -o0 monitor-sensor | while read -r line; do
      if [[ "$line" == *"Accelerometer orientation changed"* ]]; then
        orientation=$(echo "$line" | awk -F': ' '{print $2}')
        
        # Mapeamento de orientação (ajustado para o sensor rotacionado do ThinkPad Yoga)
        case "$orientation" in
          "normal")    next_rotation="right" ;;
          "right-up")  next_rotation="none" ;;
          "bottom-up") next_rotation="left" ;;
          "left-up")   next_rotation="inverted" ;;
          *)           next_rotation="none" ;;
        esac
        
        # Só executa o kscreen-doctor se a orientação mudou de verdade
        # (isso evita picos de CPU por eventos repetidos do sensor)
        if [[ "$next_rotation" != "$CURRENT_ROTATION" ]]; then
            echo "$(date): Rotating from $CURRENT_ROTATION to $next_rotation" >> "$LOGFILE"
            /usr/bin/kscreen-doctor output.eDP-1.rotation.$next_rotation >> "$LOGFILE" 2>&1
            CURRENT_ROTATION=$next_rotation
        fi
      fi
    done
}

monitor_sensor_loop
