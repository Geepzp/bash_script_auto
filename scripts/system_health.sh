#!/bin/bash

set -euo pipefail

# Define usage thresholds
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=85

# Initialize health status
STATUS=0

# Capture system information
HOSTNAME=$(hostname)

CPU_USAGE=$(top -bn2 -d 1 | grep "Cpu(s)" | tail -1 |
    awk '{printf "%.0f", 100 - $8}')

MEM_USAGE=$(free | awk '/Mem:/ {
    printf "%.0f", ($2-$7)/$2 * 100
}')

DISK_USAGE=$(df -P / | awk 'NR==2 {
    gsub(/%/, "", $5); print $5
}')

PROCESS_COUNT=$(ps -e --no-headers | wc -l)

LOAD_AVERAGE=$(uptime | awk -F 'load average:' '{print $2}')

# Display system information
echo "======================================"
echo "         SYSTEM HEALTH REPORT"
echo "======================================"
echo "Hostname: $HOSTNAME"
echo "Date: $(date)"
echo "CPU Usage: $CPU_USAGE%"
echo "Memory Usage: $MEM_USAGE%"
echo "Disk Usage: $DISK_USAGE%"
echo "Running Processes: $PROCESS_COUNT"
echo "Load Average: $LOAD_AVERAGE"
echo "======================================"

# Check CPU usage
if [[ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]]; then
    echo "WARNING: CPU usage is too high."
    STATUS=1
else
    echo "OK: CPU usage is normal."
fi

# Check memory usage
if [[ "$MEM_USAGE" -ge "$MEM_THRESHOLD" ]]; then
    echo "WARNING: Memory usage is too high."
    STATUS=1
else
    echo "OK: Memory usage is normal."
fi

# Check disk usage
if [[ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]]; then
    echo "WARNING: Disk usage is too high."
    STATUS=1
else
    echo "OK: Disk usage is normal."
fi

# Display final health status
if [[ "$STATUS" -eq 0 ]]; then
    echo "RESULT: System is healthy."
else
    echo "RESULT: System requires attention."
fi

exit "$STATUS"
