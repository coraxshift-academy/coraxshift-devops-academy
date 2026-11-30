#!/usr/bin/env bash
set -euo pipefail
# Uploads the sample site into the container.
# Usage: ./02-upload.sh [container-name]

cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
source scripts/env.sh

CONTAINER="${1:-site}"

echo "== Uploading site/index.html to ${CONTAINER} =="
az storage blob upload \
  --container-name "${CONTAINER}" \
  --name index.html \
  --file site/index.html \
  --connection-string "${AZURITE_CONN}" \
  --overwrite
