#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/integer.sh"

if (( $# == 0 )); then
    set -- 8 2 18 0 -3 87
fi

smallest=$(parse_integer "$1")
shift
for argument in "$@"; do
    value=$(parse_integer "$argument")
    if (( value < smallest )); then
        smallest=$value
    fi
done
printf '%s\n' "$smallest"
