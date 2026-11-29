#!/bin/bash

if [ -z "$1" ]; then
  echo "Usage: $0 <folder_path>"
  exit 1
fi

TARGET_DIR="$1"
if [ ! -d "$TARGET_DIR" ]; then
  echo "Error: Directory '$TARGET_DIR' does not exist."
  exit 1
fi

FOLDER_NAME=$(basename "$TARGET_DIR")
BACKUP_DIR="$HOME/${FOLDER_NAME}_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"

tar -czf "$ARCHIVE_PATH" -C "$(dirname "$TARGET_DIR")" "$FOLDER_NAME"

if [ $? -eq 0 ]; then
  FILE_SIZE=$(du -sh "$ARCHIVE_PATH" | cut -f1)
  echo "Backup created successfully!"
  echo "Filename: $ARCHIVE_NAME"
  echo "Size: $FILE_SIZE"
  echo "Backup saved in $BACKUP_DIR"
  echo "$TIMESTAMP SUCCESS $ARCHIVE_NAME Size: $FILE_SIZE" >> "${BACKUP_DIR}/backup.log"
else
  echo "Backup failed!"
  echo "$TIMESTAMP FAILED $ARCHIVE_NAME" >> "${BACKUP_DIR}/backup.log"
  exit 1
fi
