#!/bin/bash
# ============================================================
# 脚本 2：输入两个整数，比较它们的大小并输出结果
# 知识点：read 读取键盘输入、if/elif/else 条件判断、整数比较
# ============================================================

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
