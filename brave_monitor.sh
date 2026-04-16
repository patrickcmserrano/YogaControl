#!/bin/bash

# Memory threshold in MB (adjust as needed)
THRESHOLD=800

# Sleep interval in seconds
INTERVAL=30

# Keep track of notified PIDs to avoid spamming
declare -A NOTIFIED_PIDS

echo "Starting Brave Memory Monitor (Threshold: ${THRESHOLD}MB, Interval: ${INTERVAL}s)..."

while true; do
    # Current list of renderer PIDs exceeding threshold
    current_high_pids=""

    # Get all brave renderer processes
    # Output format: PID RSS
    # RSS is in KB
    ps -C brave -o pid,rss,command --no-headers | grep "type=renderer" | while read -r pid rss cmd; do
        # Convert RSS (KB) to MB
        rss_mb=$((rss / 1024))

        if [ "$rss_mb" -gt "$THRESHOLD" ]; then
            current_high_pids="${current_high_pids} $pid"

            # Only notify if we haven't notified for this PID recently (or if memory increased significantly)
            if [[ -z "${NOTIFIED_PIDS[$pid]}" ]]; then
                notify-send -u critical "Brave Memory Alert" "Brave process (PID: $pid) is consuming ${rss_mb}MB of memory!"
                echo "[$(date)] ALERT: PID $pid using ${rss_mb}MB"
                NOTIFIED_PIDS[$pid]=$rss_mb
            elif [ "$((rss_mb - NOTIFIED_PIDS[$pid]))" -gt 200 ]; then
                # Re-notify if memory usage grew by another 200MB
                notify-send -u critical "Brave Memory Alert" "Brave process (PID: $pid) increased to ${rss_mb}MB!"
                echo "[$(date)] ALERT: PID $pid grew to ${rss_mb}MB"
                NOTIFIED_PIDS[$pid]=$rss_mb
            fi
        fi
    done

    # Clean up NOTIFIED_PIDS for processes that are no longer running or no longer high
    for pid in "${!NOTIFIED_PIDS[@]}"; do
        if ! ps -p "$pid" > /dev/null; then
            unset "NOTIFIED_PIDS[$pid]"
        fi
    done

    sleep "$INTERVAL"
done
