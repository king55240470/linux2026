#!/bin/bash
# 05_min.sh —— 从一组数中找出最小值
# 用法: bash 05_min.sh

smallest=10000

for i in 8 2 18 0 -3 87
do
    if test $i -lt $smallest
    then
        smallest=$i
    fi
done

echo "数列: 8 2 18 0 -3 87"
echo "最小值: $smallest"
