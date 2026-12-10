#!/bin/bash

set -euo pipefail

# Locate the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Import external functions
source "$SCRIPT_DIR/lib/common.sh"

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=85

STATUS=0

# Function to collect CPU usage
get_cpu_usage() {
    top -bn2 -d 1 | grep "Cpu(s)" | tail -1 |
        awk '{printf "%.0f", 100 - $8}'
}

# Function to collect memory usage
get_memory_usage() {
    free | awk '/Mem:/ {
        printf "%.0f", ($2-$7)/$2 * 100
    }'
}

# Function to collect disk usage
get_disk_usage() {
    df -P / | awk 'NR==2 {
        gsub(/%/, "", $5); print $5
    }'
}

# Main function
main() {
    local cpu
    local memory
    local disk

    cpu=$(get_cpu_usage) || return 2
    memory=$(get_memory_usage) || return 2
    disk=$(get_disk_usage) || return 2

    log_info "Starting system health check."

    check_threshold "CPU" "$cpu" "$CPU_THRESHOLD" || STATUS=1

    check_threshold "Memory" "$memory" "$MEM_THRESHOLD" || STATUS=1

    check_threshold "Disk" "$disk" "$DISK_THRESHOLD" || STATUS=1

    if [[ "$STATUS" -eq 0 ]]; then
        log_info "System is healthy."
    else
        log_warning "System requires attention."
    fi

    return "$STATUS"
}

# Execute main function and capture its exit code
main_status=0

main || main_status=$?

exit "$main_status"
