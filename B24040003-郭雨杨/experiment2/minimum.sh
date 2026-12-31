#!/bin/bash
numbers=(8 2 18 0 -3 87)
smallest=${numbers[0]}
for i in "${numbers[@]}"; do
    if [ "$i" -lt "$smallest" ]; then
        smallest=$i
    fi
done
echo "$smallest"
