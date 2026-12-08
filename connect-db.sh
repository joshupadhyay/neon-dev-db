#!/usr/bin/env bash
# Opens psql on your dev branch. Extra arguments go to psql, e.g. ./connect-db.sh -c 'select 1'.
set -euo pipefail
cd "$(dirname "$0")"
set -a; source .env; set +a
: "${DEV_DATABASE_URL:?Set DEV_DATABASE_URL in .env}"
exec psql "$DEV_DATABASE_URL" "$@"
