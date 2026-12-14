#!/usr/bin/env bash
# Dump the bookings database to a timestamped file and keep two weeks of backups.
set -euo pipefail
BACKUP_DIR=/var/backups/juniper
RETENTION_DAYS=14
mkdir -p "$BACKUP_DIR"
FILE="$BACKUP_DIR/bookings-$(date +%Y%m%d-%H%M%S).sql.gz"
pg_dump --no-owner juniper_bookings | gzip > "$FILE"
find "$BACKUP_DIR" -name 'bookings-*.sql.gz' -mtime +"$RETENTION_DAYS" -delete
echo "backup written to $FILE"
