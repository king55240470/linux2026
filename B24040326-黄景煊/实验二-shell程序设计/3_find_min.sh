#!/bin/bash
# ============================================================
# 脚本 3：从给定的若干整数中寻找最小值
# 知识点：for 循环遍历列表、test 数值比较、变量更新
# ============================================================

smallest=10000

for i in 8 2 18 0 -3 87
do
    if test "$i" -lt "$smallest"
    then
        smallest=$i
    fi
done

echo "The minimum value is: $smallest"
