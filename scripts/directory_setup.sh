#!/bin/bash

set -euo pipefail

# Determine the project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Generate a daily timestamp
TIMESTAMP=$(date +%Y-%m-%d)

BASE_DIR="$PROJECT_DIR/artifacts/workspace"
LOG_DIR="$BASE_DIR/logs"
CONFIG_DIR="$BASE_DIR/config"
BACKUP_DIR="$BASE_DIR/backups/$TIMESTAMP"

# Create nested directories
mkdir -p "$LOG_DIR" "$CONFIG_DIR" "$BACKUP_DIR"

# Define files
CONFIG_FILE="$CONFIG_DIR/app.conf"
LOG_FILE="$LOG_DIR/setup_$TIMESTAMP.log"
BACKUP_FILE="$BACKUP_DIR/backup.txt"

# Create configuration file if it does not exist
if [[ ! -e "$CONFIG_FILE" ]]; then
    touch "$CONFIG_FILE"
    echo "APP_NAME=DevOpsApp" > "$CONFIG_FILE"
    echo "ENVIRONMENT=development" >> "$CONFIG_FILE"
    echo "Configuration file created."
else
    echo "Configuration file already exists."
fi

# Create daily log file
if [[ ! -e "$LOG_FILE" ]]; then
    touch "$LOG_FILE"
    echo "Setup completed on $(date)" > "$LOG_FILE"
    echo "Log file created."
else
    echo "Log file already exists."
fi

# Create backup file
if [[ ! -e "$BACKUP_FILE" ]]; then
    touch "$BACKUP_FILE"
    echo "Backup initialized on $(date)" > "$BACKUP_FILE"
    echo "Backup file created."
else
    echo "Backup file already exists."
fi

echo "Directory and file setup completed successfully."

exit 0
