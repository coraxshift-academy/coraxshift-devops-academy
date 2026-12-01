#!/usr/bin/env bash
# What it does: checks your capstone repo for the evidence a reviewer will look for.
# Why it matters: you cannot defend a project you cannot show.
set -uo pipefail

TARGET="${1:-$PWD}"
cd "$TARGET" || { echo "Folder not found: $TARGET"; exit 1; }

pass=0
fail=0

check() {
  local label="$1" condition="$2"
  if eval "$condition" >/dev/null 2>&1; then
    printf "PASS  %s\n" "$label"
    pass=$((pass+1))
  else
    printf "FAIL  %s\n" "$label"
    fail=$((fail+1))
  fi
}

echo "== Checking $TARGET =="
echo
check "README explains what the app does"      "[ -f README.md ] && grep -qi 'what' README.md"
check "Architecture diagram is present"        "ls docs/*architecture* >/dev/null 2>&1 || grep -qi 'architecture' README.md"
check "Application code is committed"          "ls app src . >/dev/null 2>&1"
check "Dockerfile exists"                      "[ -f Dockerfile ]"
check "Kubernetes manifests exist"             "ls k8s/*.yaml >/dev/null 2>&1 || ls *.yaml >/dev/null 2>&1"
check "CI workflow exists"                     "ls .github/workflows/*.yml >/dev/null 2>&1"
check "Monitoring config exists"               "ls monitoring/*.yml >/dev/null 2>&1 || [ -f prometheus.yml ]"
check "Runbook is written"                     "ls docs/*runbook* >/dev/null 2>&1 || grep -qi 'runbook' README.md"
check "Rollback step documented"               "grep -rqi 'rollback' README.md docs 2>/dev/null"
check "Cost note is documented"                "grep -rqi 'cost' README.md docs 2>/dev/null"

echo
echo "== Result: $pass passed, $fail failed =="
[ "$fail" -eq 0 ] && echo "Capstone evidence complete." || echo "Fix the FAIL lines above, then run again."
exit 0
