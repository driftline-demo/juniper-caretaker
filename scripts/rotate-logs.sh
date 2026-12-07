#!/usr/bin/env bash
# Compress logs older than 1 day and delete compressed logs older than 60 days.
set -euo pipefail
LOG_DIR=/var/log/juniper
find "$LOG_DIR" -name '*.log' -mtime +1 -exec gzip -f {} \;
find "$LOG_DIR" -name '*.log.gz' -mtime +60 -delete
df -h /var | tail -1
