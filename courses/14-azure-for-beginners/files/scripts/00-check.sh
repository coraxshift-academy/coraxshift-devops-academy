#!/usr/bin/env bash
set -euo pipefail
# Confirms the tools are present and Azurite is listening.

echo "== Azure CLI =="
if command -v az >/dev/null 2>&1; then
  az version --output tsv 2>/dev/null | head -1 || az version
else
  echo "MISSING: the Azure CLI. Install it with the command in GETTING-STARTED.md"
fi

echo
echo "== Docker =="
if command -v docker >/dev/null 2>&1; then
  docker --version
else
  echo "MISSING: Docker. Install Docker Desktop, or run this inside a Codespace."
fi

echo
echo "== Is Azurite listening on 10000? =="
if (exec 3<>/dev/tcp/127.0.0.1/10000) 2>/dev/null; then
  echo "yes: port 10000 is open"
else
  echo "no: start it with 'docker compose up -d' in this folder"
fi
