#!/bin/bash
set -e
LOG_FILE="/home/$USER/myproject/logs/backup.log"
BACKUP_DIR="/home/$USER/backups"
DATE=$(date +%Y-%m-%d_%H-%M)
FILENAME="myproject_$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"
tar -czf "$BACKUP_DIR/$FILENAME" /home/$USER/myproject

SIZE=$(du -h "$BACKUP_DIR/$FILENAME" | cut -f1)
echo "$(date): Backup created: $FILENAME ($SIZE)" >> "$LOG_FILE"
