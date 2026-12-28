#!/bin/bash
# 实验二：输入两个整数，比较大小
echo "Enter the first integer:"
read -r first
echo "Enter the second integer:"
read -r second
if [ "$first" -gt "$second" ]; then
    echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]; then
    echo "$first is less than $second"
else
    echo "$first is equal to $second"
fi
