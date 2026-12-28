#!/bin/bash
# 实验二 3.(3) 从若干数中寻找最小值（for 循环）
# 学号: B24040611  姓名: 汗巴尔·哈尔恒

smallest=10000
for i in 8 2 18 0 -3 87; do
  if test $i -lt $smallest; then
    smallest=$i
  fi
done
echo "最小值为: $smallest"
