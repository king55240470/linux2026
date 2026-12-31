#!/bin/bash
echo "Enter the first integer:"
read -r first || exit 1
echo "Enter the second integer:"
read -r second || exit 1

# 先检查两个输入，避免比较失败后误报相等。
for number in "$first" "$second"; do
    if ! [[ $number =~ ^[+-]?[0-9]+$ ]] || ! [ "$number" -eq "$number" ] 2>/dev/null; then
        echo "Please enter two valid integers." >&2
        exit 1
    fi
done

if [ "$first" -gt "$second" ]; then
    echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]; then
    echo "$first is less than $second"
else
    echo "$first is equal to $second"
fi
