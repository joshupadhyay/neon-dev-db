#!/usr/bin/env bash
# Resets your dev branch to a fresh copy of its parent (main). All data on your branch is replaced.
# Your connection string doesn't change.
set -euo pipefail
cd "$(dirname "$0")"
set -a; source .env; set +a
: "${NEON_API_KEY:?Set NEON_API_KEY in .env}"
: "${NEON_PROJECT_ID:?Set NEON_PROJECT_ID in .env}"
: "${DEV_BRANCH_ID:?Set DEV_BRANCH_ID in .env}"

api="https://console.neon.tech/api/v2/projects/$NEON_PROJECT_ID/branches"
auth=(--header "authorization: Bearer $NEON_API_KEY" --header "accept: application/json")

branch=$(curl --silent --fail-with-body "${auth[@]}" "$api/$DEV_BRANCH_ID")
name=$(jq -r '.branch.name' <<<"$branch")
parent_id=$(jq -r '.branch.parent_id // empty' <<<"$branch")

# Refuse anything that could be main: a protected branch, the default branch, or a branch with no parent.
if [[ $(jq -r '.branch.protected' <<<"$branch") == "true" || $(jq -r '.branch.default' <<<"$branch") == "true" || -z "$parent_id" ]]; then
  echo "Refusing: $name ($DEV_BRANCH_ID) is protected, the default branch, or has no parent. Check DEV_BRANCH_ID." >&2
  exit 1
fi

read -r -p "Replace all data on '$name' with a fresh copy of its parent? [y/N] " answer
[[ "$answer" == "y" ]] || exit 1

curl --silent --fail-with-body "${auth[@]}" --request POST --header "content-type: application/json" \
  --data "{\"source_branch_id\": \"$parent_id\"}" "$api/$DEV_BRANCH_ID/restore" >/dev/null
echo "Reset '$name' from its parent. Existing connections reconnect on their own."
