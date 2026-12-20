
#!/bin/bash

# Vultr VPS System Monitoring Script

LOG_FILE="/var/log/vultr-monitor.log"

DISK_THRESHOLD=80
MEMORY_THRESHOLD=80
LOAD_THRESHOLD=2.0

WARNINGS=0

echo "====================================" >> "$LOG_FILE"
echo "Monitoring started: $(date)" >> "$LOG_FILE"

# Disk usage
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk Usage: ${DISK_USAGE}%" >> "$LOG_FILE"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "WARNING: Disk usage above ${DISK_THRESHOLD}%" >> "$LOG_FILE"
    WARNINGS=$((WARNINGS+1))
fi

# Memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

echo "Memory Usage: ${MEMORY_USAGE}%" >> "$LOG_FILE"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "WARNING: Memory usage above ${MEMORY_THRESHOLD}%" >> "$LOG_FILE"
    WARNINGS=$((WARNINGS+1))
fi

# System load
LOAD=$(awk '{print $1}' /proc/loadavg)

echo "System Load: $LOAD" >> "$LOG_FILE"

if awk -v load="$LOAD" -v threshold="$LOAD_THRESHOLD" \
    'BEGIN {exit !(load > threshold)}'; then
    echo "WARNING: System load above $LOAD_THRESHOLD" >> "$LOG_FILE"
    WARNINGS=$((WARNINGS+1))
fi

# Uptime
UPTIME=$(uptime -p)

echo "System Uptime: $UPTIME" >> "$LOG_FILE"

# Final status
if [ "$WARNINGS" -gt 0 ]; then
    echo "RESULT: $WARNINGS warning(s) detected." >> "$LOG_FILE"
    echo "Monitoring completed with warnings." >> "$LOG_FILE"
    exit 1
else
    echo "RESULT: All metrics within thresholds." >> "$LOG_FILE"
    exit 0
fi
