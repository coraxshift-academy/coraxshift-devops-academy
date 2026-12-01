#!/usr/bin/env bash
# What it does: simulates a deployment that fails its health check, then rolls back.
# Why it matters: rollback is a plan, not a prayer. Practise it where nothing can break.
set -euo pipefail

APP_DIR="${1:-$PWD/shop-app}"
GOOD_VERSION="1.0.0"
BAD_VERSION="1.1.0"

mkdir -p "$APP_DIR/releases"
cd "$APP_DIR"

echo "$GOOD_VERSION" > current_version.txt
echo "== Starting from version $(cat current_version.txt) =="

deploy() {
  local version="$1" health="$2"
  echo
  echo "-- Deploying $version --"
  echo "$version" > releases/"$version".txt
  echo "Copied files, restarting service"
  sleep 1
  if [ "$health" = "ok" ]; then
    echo "$version" > current_version.txt
    echo "Health check: PASS. Live version is $version"
    return 0
  fi
  echo "Health check: FAIL. Rolling back"
  return 1
}

if deploy "$BAD_VERSION" "fail"; then
  echo "Deployment succeeded (this should not happen)"
else
  echo
  echo "-- Rollback --"
  echo "Restoring $(cat current_version.txt)"
  echo "Health check: PASS. Live version is $(cat current_version.txt)"
fi

echo
echo "== Release history =="
ls releases
