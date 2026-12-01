#!/usr/bin/env bash
# What it does: shows how chmod changes who can read, write and run a file.
# Why it matters: most "permission denied" errors are a wrong number, not a broken server.
set -euo pipefail

PRACTICE="$HOME/practice"
FILE="$PRACTICE/scripts/hello.sh"

mkdir -p "$PRACTICE/scripts"
printf '#!/usr/bin/env bash\necho hello\n' > "$FILE"

echo "== Default permissions =="
ls -l "$FILE"

echo
echo "== Make it executable (chmod +x) =="
chmod +x "$FILE"
ls -l "$FILE"

echo
echo "== Numeric view (755 means owner rwx, group rx, others rx) =="
stat -c "%a %n" "$FILE"

echo
echo "== Now run it =="
"$FILE"
