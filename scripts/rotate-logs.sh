#!/usr/bin/env bash
# Compress logs older than 1 day and delete compressed logs older than 30 days (GDPR).
set -euo pipefail
LOG_DIR=/var/log/juniper
find "$LOG_DIR" -name '*.log' -mtime +1 -exec gzip -f {} \;
find "$LOG_DIR" -name '*.log.gz' -mtime +30 -delete
df -h /var | tail -1
