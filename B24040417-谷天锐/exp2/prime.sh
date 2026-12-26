#!/bin/bash
set -eu
prime() {
    local n=$1 j
    (( n >= 2 )) || return 1
    for ((j=2; j<=n/j; ++j)); do
        (( n%j != 0 )) || return 1
    done
    return 0
}
if (( $# != 1 )) || ! [[ $1 =~ ^-?(0|[1-9][0-9]{0,8})$ ]]; then
    echo "Usage: bash prime.sh INTEGER (up to 9 digits, no leading zeros)" >&2
    exit 2
fi
if prime "$1"; then echo "$1 is a prime!"; else echo "$1 is not a prime!"; fi
