#!/usr/bin/env bash
# What it does: builds a practice folder with three subfolders and two files.
# Why it matters: every Linux lesson needs a safe place to work.
set -euo pipefail

PRACTICE="$HOME/practice"

echo "== Creating $PRACTICE =="
mkdir -p "$PRACTICE/notes" "$PRACTICE/logs" "$PRACTICE/scripts"
touch "$PRACTICE/notes/todo.txt" "$PRACTICE/logs/app.log"

echo "hello from the practice folder" > "$PRACTICE/notes/welcome.txt"

echo
echo "== What is inside =="
ls -l "$PRACTICE"
