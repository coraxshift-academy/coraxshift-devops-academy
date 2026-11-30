#!/usr/bin/env bash
set -euo pipefail
# Removes the container, then stops Azurite and deletes its stored data.

cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
source scripts/env.sh

CONTAINER="${1:-site}"

echo "== Deleting container: ${CONTAINER} =="
az storage container delete \
  --name "${CONTAINER}" \
  --connection-string "${AZURITE_CONN}" 2>/dev/null || echo "container already gone"

echo
echo "== Stopping Azurite and removing its data =="
docker compose down -v

echo
echo "Done. Nothing is left running and nothing is billing."
