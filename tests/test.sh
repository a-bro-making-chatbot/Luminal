#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROGRAM="$ROOT/src/luminal"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

bash -n "$PROGRAM"
[[ -x "$PROGRAM" ]]
cd "$TMP"

# Exercise the REPL without a terminal.
printf 'create note.txt\nread note.txt\nversion\nexit\n' | "$PROGRAM" > output.txt
[[ -f note.txt ]]
grep -q 'File created: note.txt' output.txt
grep -q 'Luminal 1.0.0' output.txt
grep -q 'Goodbye!' output.txt

# Creating an existing file must not overwrite it.
printf 'keep' > protected.txt
if printf 'create protected.txt\nexit\n' | "$PROGRAM" > /dev/null 2>&1; then :; fi
[[ "$(cat protected.txt)" == 'keep' ]]

printf 'All Luminal tests passed.\n'
