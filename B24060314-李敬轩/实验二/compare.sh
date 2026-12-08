#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/integer.sh"

printf 'Enter the first integer:\n'
if ! IFS= read -r first; then
    printf 'Missing first integer.\n' >&2
    exit 2
fi
printf 'Enter the second integer:\n'
if ! IFS= read -r second; then
    printf 'Missing second integer.\n' >&2
    exit 2
fi

first=$(parse_integer "$first")
second=$(parse_integer "$second")
if (( first > second )); then
    printf '%s is greater than %s\n' "$first" "$second"
elif (( first < second )); then
    printf '%s is less than %s\n' "$first" "$second"
else
    printf '%s is equal to %s\n' "$first" "$second"
fi
