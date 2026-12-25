#!/bin/bash
# 实验二 3-4：计算当前目录下可执行文件的个数
# 说明：目录本身也带 x 权限，因此加上 -f 判断，只统计普通文件。

count=0

for i in *
do
    if [ -f "$i" ] && [ -x "$i" ]
    then
        count=`expr $count + 1`
    fi
done

echo "Total of $count files executable"
