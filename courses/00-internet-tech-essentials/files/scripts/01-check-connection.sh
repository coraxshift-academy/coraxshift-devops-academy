#!/usr/bin/env bash
# What it does: asks a website for its response headers, without downloading the page.
# Why it matters: this single request proves DNS, network, TLS and HTTP all work.
set -euo pipefail

echo "== Requesting https://example.com =="
curl -sI https://example.com | head -5

echo
echo "== Status code =="
curl -s -o /dev/null -w "HTTP status: %{http_code}\n" https://example.com
curl -s -o /dev/null -w "Time taken:  %{time_total} seconds\n" https://example.com
