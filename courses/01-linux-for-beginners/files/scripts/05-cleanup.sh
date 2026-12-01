#!/usr/bin/env bash
# What it does: removes the practice folder created in step 1.
set -euo pipefail

PRACTICE="$HOME/practice"
echo "== Removing $PRACTICE =="
rm -rf "$PRACTICE"
ls -d "$PRACTICE" 2>/dev/null && echo "still there" || echo "removed"
