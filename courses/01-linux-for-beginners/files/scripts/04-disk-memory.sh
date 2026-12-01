#!/usr/bin/env bash
# What it does: shows disk space and memory, the two things that fill up silently.
# Why it matters: a full disk breaks logging, databases and deployments before anyone notices.
set -euo pipefail

echo "== Disk =="
df -h | grep -v tmpfs

echo
echo "== Memory =="
free -h
