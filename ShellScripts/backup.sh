#!/bin/bash
# Author: Raghav Kumar (Roll No: 2601630013)
# Description: Creates a timestamped compressed backup of a given folder.

if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory '$SOURCE_DIR' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

RESOLVED_DIR=$(realpath "$SOURCE_DIR")
PARENT_DIR=$(dirname "$RESOLVED_DIR")
FOLDER_NAME=$(basename "$RESOLVED_DIR")

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$FOLDER_NAME"; then
    BACKUP_SIZE=$(du -sh "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Backup created successfully: $ARCHIVE_PATH (Size: $BACKUP_SIZE)"
    echo "[$TIMESTAMP] SUCCESS: Backed up '$SOURCE_DIR' -> '$ARCHIVE_NAME' (Size: $BACKUP_SIZE)" >> "$LOG_FILE"
else
    echo "Error: Failed to create backup archive."
    echo "[$TIMESTAMP] FAILED: Backup failed for '$SOURCE_DIR'" >> "$LOG_FILE"
    exit 1
fi
