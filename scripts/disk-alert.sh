#!/usr/bin/env bash
# Alert the on-call person when the disk of the API server is almost full.
set -euo pipefail
THRESHOLD=85
USED=$(df --output=pcent / | tail -1 | tr -dc '0-9')
if [ "$USED" -ge "$THRESHOLD" ]; then
  echo "Disk usage at ${USED}% (threshold ${THRESHOLD}%)" | mail -s "[juniper] disk almost full" oncall@juniper.example
fi
