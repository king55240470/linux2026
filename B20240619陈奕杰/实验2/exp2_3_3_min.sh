#!/bin/bash
# 实验二  3-3  从若干个数中寻找最小值（for 循环）
# 用法：bash exp2_3_3_min.sh

smallest=10000

for i in 8 2 18 0 -3 87
do
    if test $i -lt $smallest
    then
        smallest=$i
    fi
done

echo "最小值为：$smallest"
