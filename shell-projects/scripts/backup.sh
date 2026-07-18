#!/bin/bash
# backup.sh
# Creates a timestamped .tar.gz backup of a given directory.
#
# Usage: ./backup.sh <source_directory> [destination_directory]
# Example: ./backup.sh ~/Documents ~/Backups

set -e

SOURCE_DIR="$1"
DEST_DIR="${2:-.}"

if [ -z "$SOURCE_DIR" ]; then
    echo "Usage: $0 <source_directory> [destination_directory]"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: source directory '$SOURCE_DIR' does not exist."
    exit 1
fi

mkdir -p "$DEST_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BASENAME=$(basename "$SOURCE_DIR")
BACKUP_FILE="${DEST_DIR}/${BASENAME}_backup_${TIMESTAMP}.tar.gz"

echo "Backing up '$SOURCE_DIR' to '$BACKUP_FILE' ..."
tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$BASENAME"

echo "Backup complete: $BACKUP_FILE"
echo "Size: $(du -h "$BACKUP_FILE" | cut -f1)"
