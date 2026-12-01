#!/usr/bin/env bash
# What it does: turns a name (example.com) into an IP address.
# Why it matters: DNS is the phone book of the internet. If it fails, nothing else works.
set -euo pipefail

NAME="${1:-example.com}"

echo "== Looking up: $NAME =="

if command -v dig >/dev/null 2>&1; then
  dig +short "$NAME" | head -3
else
  echo "(dig is not installed here, using python3 instead)"
  python3 - "$NAME" <<'PY'
import socket, sys
name = sys.argv[1]
for info in socket.getaddrinfo(name, 443, proto=socket.IPPROTO_TCP):
    print(info[4][0])
PY
fi
