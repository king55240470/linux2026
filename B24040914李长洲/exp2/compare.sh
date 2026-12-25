#!/bin/bash
# Experiment 2: read two integers and compare them.

echo "Enter the first integer:"
if ! IFS= read -r first; then
    echo "Error: first integer is missing." >&2
    exit 2
fi
echo "Enter the second integer:"
if ! IFS= read -r second; then
    echo "Error: second integer is missing." >&2
    exit 2
fi

if [[ ! $first =~ ^-?[0-9]+$ || ! $second =~ ^-?[0-9]+$ ]]; then
    echo "Error: both inputs must be integers." >&2
    exit 2
fi

if [ "$first" -gt "$second" ]; then
    echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]; then
    echo "$first is less than $second"
else
    echo "$first is equal to $second"
fi
