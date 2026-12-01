#!/usr/bin/env bash
# What it does: lists running processes and shows how to read CPU and memory use.
# Why it matters: "the server is slow" is answered here, not by restarting things.
set -euo pipefail

echo "== My processes =="
ps -u "$(whoami)" -o pid,ppid,pcpu,pmem,comm | head -8

echo
echo "== Top 5 by CPU =="
ps -eo pid,pcpu,pmem,comm --sort=-pcpu | head -6
