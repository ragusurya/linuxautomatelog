#!/bin/bash

# Configuration
SOURCE_LOGS="/var/log/syslog /var/log/auth.log"
BASE_DIR="$HOME/backups"
BACKUP_DIR="$BASE_DIR/logs"
SCRIPT_LOG="$BASE_DIR/backup_monitor.log"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/log_backup_$TIMESTAMP.tar.gz"
RETENTION_DAYS=7

# Create required directories
mkdir -p "$BACKUP_DIR"

# Start backup logging
echo "[$TIMESTAMP] Starting log backup..." >> "$SCRIPT_LOG"

# Perform backup
if tar -czf "$BACKUP_FILE" $SOURCE_LOGS 2>> "$SCRIPT_LOG"; then
    echo "[$TIMESTAMP] SUCCESS: Backup created at $BACKUP_FILE" >> "$SCRIPT_LOG"
else
    echo "[$TIMESTAMP] ERROR: Backup failed!" >> "$SCRIPT_LOG"
    exit 1
fi

# Cleanup old backups
find "$BACKUP_DIR" -name "log_backup_*.tar.gz" -mtime +$RETENTION_DAYS -delete
echo "[$TIMESTAMP] Cleanup complete." >> "$SCRIPT_LOG"

