#!/usr/bin/env bash
# What it does: checks whether a port on a host accepts connections.
# Why it matters: "the site is down" is usually "the port is closed".
set -euo pipefail

HOST="${1:-example.com}"
PORT="${2:-443}"

echo "== Checking $HOST port $PORT =="
python3 - "$HOST" "$PORT" <<'PY'
import socket, sys
host, port = sys.argv[1], int(sys.argv[2])
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.settimeout(5)
try:
    s.connect((host, port))
    print(f"{host}:{port} is OPEN")
except Exception as exc:
    print(f"{host}:{port} is CLOSED or blocked ({exc})")
finally:
    s.close()
PY
