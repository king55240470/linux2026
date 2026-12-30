#!/bin/bash
# 实验二 3.2  输入两个整数，比较它们的大小并输出结果
# 用法：./compare.sh   （运行后依次输入两个整数）

echo "Enter the first integer:"
read first
echo "Enter the second integer:"
read second

if [ "$first" -gt "$second" ]
then
    echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]
then
    echo "$first is less than $second"
else
    echo "$first is equal to $second"
fi
