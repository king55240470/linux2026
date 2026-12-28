#!/bin/bash
# 实验二 3.(4) 计算当前目录下可执行文件的个数
# 学号: B24040611  姓名: 汗巴尔·哈尔恒

count=0
for i in *; do
  if test -x "$i"; then
    count=`expr $count + 1`
  fi
done
echo "Total of $count files executable"
