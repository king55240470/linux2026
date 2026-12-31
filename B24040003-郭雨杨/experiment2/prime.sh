#!/bin/bash
prime() {
    [ "$1" -ge 2 ] || return 1
    # 显式指定十进制，带前导零的数也按十进制处理。
    local n=$((10#$1)) j=2
    while (( j <= n / j )); do
        if (( n % j == 0 )); then
            return 1
        fi
        j=$((j + 1))
    done
    return 0
}

if [ "$#" -ne 1 ] || ! [[ $1 =~ ^[+-]?[0-9]+$ ]] || ! [ "$1" -eq "$1" ] 2>/dev/null; then
    echo "Usage: $0 integer" >&2
    exit 1
fi

if prime "${1#+}"; then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
