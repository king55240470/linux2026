#!/usr/bin/env bash
set -euo pipefail

# The exercises accept signed 32-bit decimal integers.
parse_integer() {
    if [[ $1 =~ ^([+-]?)0*([0-9]{1,10})$ ]]; then
        local sign=${BASH_REMATCH[1]}
        local value=$((10#${BASH_REMATCH[2]}))
        if [[ $sign == - ]]; then
            value=$((-value))
        fi
        if (( value >= -2147483648 && value <= 2147483647 )); then
            printf '%s\n' "$value"
            return 0
        fi
    fi
    printf 'Invalid 32-bit decimal integer: %s\n' "$1" >&2
    return 2
}
