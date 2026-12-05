#!/usr/bin/env bash
# Author: Piyush Das

set -euo pipefail

if [ "$#" -lt 1 ]; then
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

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="$BACKUP_DIR/$ARCHIVE_NAME"
LOG_FILE="$BACKUP_DIR/backup.log"

if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
  SIZE=$(du -h "$ARCHIVE_PATH" | cut -f1)
  echo "Backup created: $ARCHIVE_NAME (Size: $SIZE)"
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] SUCCESS: Created $ARCHIVE_NAME from '$SOURCE_DIR' ($SIZE)" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'."
  echo "[$(date +"%Y-%m-%d %H:%M:%S")] FAILURE: Could not archive '$SOURCE_DIR'" >> "$LOG_FILE"
  exit 1
fi
