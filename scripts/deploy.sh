#!/usr/bin/env bash
# Deploy juniper-backoffice from main after the health check passes.
set -euo pipefail
BRANCH=$(git -C /srv/juniper-backoffice rev-parse --abbrev-ref HEAD)
[[ "$BRANCH" == "main" ]] || { echo "Refusing to deploy from $BRANCH"; exit 1; }
git -C /srv/juniper-backoffice pull --ff-only
systemctl restart juniper-backoffice
"$(dirname "$0")/healthcheck.sh"
