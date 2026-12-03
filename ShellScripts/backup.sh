#!/usr/bin/env bash
# Author: Inesh Tandon
# Roll No: 2601660052
# Description: Creates timestamped compressed backups of a target folder (Q2B - CSE103 Capstone)

if [ $# -eq 0 ]; then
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
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")" 2>/dev/null

if [ $? -eq 0 ]; then
    ARCHIVE_SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "SUCCESS: Created backup '${ARCHIVE_NAME}' (Size: ${ARCHIVE_SIZE}) at ${BACKUP_DIR}"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Backed up '${SOURCE_DIR}' -> ${ARCHIVE_NAME} (${ARCHIVE_SIZE})" >> "$LOG_FILE"
else
    echo "ERROR: Backup failed for '${SOURCE_DIR}'."
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] FAILED: Backup error for '${SOURCE_DIR}'" >> "$LOG_FILE"
    exit 1
fi
