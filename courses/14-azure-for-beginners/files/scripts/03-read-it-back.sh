#!/usr/bin/env bash
set -euo pipefail
# Lists the blobs, then downloads one and prints its first lines.
# Usage: ./03-read-it-back.sh [container-name]

cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
source scripts/env.sh

CONTAINER="${1:-site}"
OUT="/tmp/coraxshift-downloaded.html"

echo "== What is in the container =="
az storage blob list \
  --container-name "${CONTAINER}" \
  --connection-string "${AZURITE_CONN}" \
  --output table

echo
echo "== Downloading index.html to ${OUT} =="
az storage blob download \
  --container-name "${CONTAINER}" \
  --name index.html \
  --file "${OUT}" \
  --connection-string "${AZURITE_CONN}" \
  --overwrite

echo
echo "== First three lines of what came back =="
head -3 "${OUT}"
