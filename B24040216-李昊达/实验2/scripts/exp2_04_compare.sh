#!/bin/sh
# ============================================================
# 实验二 · 3.2 输入两个整数并比较大小
# 姓名：李昊达    学号后四位：0216
# 用法：sh exp2_04_compare.sh   （按提示输入两个整数）
# ============================================================

echo "================================================================"
echo " 实验二 · 两数比较   姓名：李昊达   学号后四位：0216"
echo "================================================================"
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
