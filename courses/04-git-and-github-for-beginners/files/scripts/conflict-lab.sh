#!/usr/bin/env bash
# What it does: creates a real merge conflict, shows the markers, then resolves it.
# Why it matters: a conflict is not damage. It is git asking you to choose.
set -euo pipefail

LAB="${1:-$PWD/conflict-lab}"

rm -rf "$LAB"
mkdir -p "$LAB"
cd "$LAB"
git init -q
git config user.email "student@example.com"
git config user.name "Student"

printf 'Price: 100\n' > price.txt
git add price.txt
git commit -qm "Add price"

git checkout -q -b branch-a
printf 'Price: 120\n' > price.txt
git commit -qam "Branch A raises price"

git checkout -q main 2>/dev/null || git checkout -q master
printf 'Price: 150\n' > price.txt
git commit -qam "Main raises price"

echo "== Merging branch-a (this will conflict) =="
git merge branch-a -m "Merge branch A" 2>&1 || true

echo
echo "== The conflict markers inside price.txt =="
cat price.txt

echo
echo "== Resolving: keep 150 =="
printf 'Price: 150\n' > price.txt
git add price.txt
git commit -qm "Resolve conflict: keep 150"
git log --oneline -2
echo
echo "Conflict resolved."
