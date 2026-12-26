#!/bin/bash
set -eu
echo "Enter the first integer:"
read -r first
echo "Enter the second integer:"
read -r second
for n in "$first" "$second"; do
    [[ $n =~ ^-?[0-9]+$ ]] || { echo "Invalid integer" >&2; exit 2; }
done
if [ "$first" -gt "$second" ]; then
    echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]; then
    echo "$first is less than $second"
else
    echo "$first is equal to $second"
fi
