#!/usr/bin/env bash
set -euo pipefail
# Creates the container that will hold the website files.
# Usage: ./01-create-container.sh [container-name]

cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
source scripts/env.sh

CONTAINER="${1:-site}"

echo "== Creating container: ${CONTAINER} =="
az storage container create \
  --name "${CONTAINER}" \
  --connection-string "${AZURITE_CONN}" \
  --output json

echo
echo "== Containers now =="
az storage container list \
  --connection-string "${AZURITE_CONN}" \
  --output table
