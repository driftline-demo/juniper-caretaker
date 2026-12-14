#!/usr/bin/env bash
# Restore the bookings database from a backup file: ./restore.sh /var/backups/juniper/bookings-....sql.gz
set -euo pipefail
FILE=${1:?usage: restore.sh <backup.sql.gz>}
[[ -f "$FILE" ]] || { echo "No such file: $FILE" >&2; exit 1; }
gunzip -c "$FILE" | psql juniper_bookings
echo "restored $FILE"
