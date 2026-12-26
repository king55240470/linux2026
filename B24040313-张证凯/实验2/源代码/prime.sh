#!/bin/bash
prime() {
    local n=$1
    local j=2
    if [ "$n" -lt 2 ]; then
        return 1
    fi
    while [ "$j" -le "$((n / 2))" ]; do
        if [ "$((n % j))" -eq 0 ]; then
            return 1
        fi
        j=$((j + 1))
    done
    return 0
}

if prime "$1"; then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
