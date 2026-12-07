#!/usr/bin/env bash
set -euo pipefail
for i in {1..10}; do
  if curl -fsS -H 'X-Member-Id: healthcheck' http://localhost:3000/bookings >/dev/null; then echo "healthy"; exit 0; fi
  sleep 2
done
echo "unhealthy" >&2
exit 1
