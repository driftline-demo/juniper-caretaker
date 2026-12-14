#!/usr/bin/env bash
# Compress logs older than 1 day and delete compressed logs older than 14 days (runbook).
set -euo pipefail
LOG_DIR=/var/log/juniper
find "$LOG_DIR" -name '*.log' -mtime +1 -exec gzip -f {} \;
find "$LOG_DIR" -name '*.log.gz' -mtime +14 -delete
df -h /var | tail -1
