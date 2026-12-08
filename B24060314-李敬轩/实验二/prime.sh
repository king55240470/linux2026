#!/usr/bin/env bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/integer.sh"

is_prime() {
    local number=$1
    local divisor
    if (( number < 2 )); then
        return 1
    fi
    for ((divisor = 2; divisor <= number / divisor; divisor++)); do
        if (( number % divisor == 0 )); then
            return 1
        fi
    done
    return 0
}

if (( $# != 1 )); then
    printf 'Usage: bash %s INTEGER\n' "$0" >&2
    exit 2
fi

number=$(parse_integer "$1")
if is_prime "$number"; then
    printf '%d is a prime!\n' "$number"
else
    printf '%d is not a prime!\n' "$number"
fi
