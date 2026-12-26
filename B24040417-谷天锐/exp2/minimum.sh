#!/bin/bash
set -eu
if (( $# == 0 )); then set -- 8 2 18 0 -3 87; fi
smallest=$1
for i in "$@"; do
    [[ $i =~ ^-?[0-9]+$ ]] || { echo "Invalid integer" >&2; exit 2; }
    if [ "$i" -lt "$smallest" ]; then smallest=$i; fi
done
echo "$smallest"
