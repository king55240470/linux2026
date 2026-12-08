#!/usr/bin/env bash
set -euo pipefail

shopt -s nullglob dotglob
count=0
for entry in *; do
    if [[ -f "$entry" && -x "$entry" ]]; then
        count=$((count + 1))
    fi
done
printf 'Total of %d files executable\n' "$count"
