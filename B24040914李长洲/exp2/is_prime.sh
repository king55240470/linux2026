#!/bin/bash
# Experiment 2: decide primality with a shell function and its return status.

prime()
{
    local n=$1 i

    # 0, 1 and negative integers are not prime.
    if (( n < 2 )); then
        return 1
    fi
    if (( n == 2 )); then
        return 0
    fi
    if (( n % 2 == 0 )); then
        return 1
    fi
    # Test odd divisors only, up to sqrt(n), without an external expr call.
    for (( i = 3; i <= n / i; i += 2 )); do
        if (( n % i == 0 )); then
            return 1
        fi
    done
    return 0
}

if (( $# != 1 )); then
    echo "Usage: $0 integer" >&2
    exit 2
fi
if [[ ! $1 =~ ^-?[0-9]+$ ]]; then
    echo "Error: input must be an integer." >&2
    exit 2
fi

if prime "$1"; then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
