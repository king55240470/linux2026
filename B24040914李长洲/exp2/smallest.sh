#!/bin/bash
# Experiment 2: find the minimum of the handout's numbers (or CLI arguments).

if (( $# > 0 )); then
    numbers=("$@")
else
    numbers=(8 2 18 0 -3 87)
fi

for number in "${numbers[@]}"; do
    if [[ ! $number =~ ^-?[0-9]+$ ]]; then
        echo "Error: all inputs must be integers." >&2
        exit 2
    fi
done

smallest=${numbers[0]}
for number in "${numbers[@]}"; do
    if [ "$number" -lt "$smallest" ]; then
        smallest=$number
    fi
done

echo "$smallest"
