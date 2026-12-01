#!/usr/bin/env bash
# What it does: creates a small repo, makes two branches, and merges them.
# Why it matters: this is the whole daily workflow, in one runnable script.
set -euo pipefail

LAB="${1:-$PWD/git-lab}"

echo "== Creating the lab in $LAB =="
rm -rf "$LAB"
mkdir -p "$LAB"
cd "$LAB"
git init -q
git config user.email "student@example.com"
git config user.name "Student"

echo "== First commit =="
printf 'Welcome to the shop\n' > README.md
git add README.md
git commit -qm "Add README"
git log --oneline

echo
echo "== Create a branch and change the same file =="
git checkout -q -b feature/opening-hours
printf 'Welcome to the shop\nOpen 9am to 6pm\n' > README.md
git commit -qam "Add opening hours"
git log --oneline -1

echo
echo "== Back to main and merge =="
git checkout -q main 2>/dev/null || git checkout -q master
git merge -q feature/opening-hours -m "Merge opening hours"
echo
echo "== History with branches =="
git log --oneline --graph --all
echo
echo "== The file now =="
cat README.md
