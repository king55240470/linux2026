#!/bin/bash
set -eu
shopt -s nullglob dotglob
count=0
for file in *; do
    if [[ -f "$file" && -x "$file" ]]; then
        count=$((count+1))
    fi
done
echo "Total of $count files executable"
