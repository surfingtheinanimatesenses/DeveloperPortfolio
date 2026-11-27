#!/usr/bin/env bash
# Author: Archit Shukla (Roll No: 2601010043)
# Description: Creates a timestamped compressed backup of a target folder.

set -euo pipefail

if [ "$#" -lt 1 ] || [ -z "${1:-}" ]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE_DIR="${1%/}"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Folder '$SOURCE_DIR' does not exist." >&2
  exit 1
fi

BACKUP_ROOT="${HOME}/DeveloperPortfolio_Backups"
LOG_FILE="${BACKUP_ROOT}/backup.log"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
LOG_TIME="$(date '+%Y-%m-%d %H:%M:%S')"
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_ROOT}/${ARCHIVE_NAME}"

mkdir -p "$BACKUP_ROOT"

PARENT_DIR="$(cd "$(dirname "$SOURCE_DIR")" && pwd)"
TARGET_BASE="$(basename "$SOURCE_DIR")"

if tar -czf "$ARCHIVE_PATH" -C "$PARENT_DIR" "$TARGET_BASE"; then
  ARCHIVE_SIZE="$(du -h "$ARCHIVE_PATH" | cut -f1)"
  echo "Backup successful: ${ARCHIVE_NAME} (Size: ${ARCHIVE_SIZE})"
  echo "Saved to: ${ARCHIVE_PATH}"
  echo "[${LOG_TIME}] SUCCESS | source=${SOURCE_DIR} | file=${ARCHIVE_NAME} | size=${ARCHIVE_SIZE}" >> "$LOG_FILE"
else
  echo "Error: Backup failed for '$SOURCE_DIR'." >&2
  echo "[${LOG_TIME}] FAILED | source=${SOURCE_DIR}" >> "$LOG_FILE"
  exit 1
fi
