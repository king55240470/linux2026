#!/bin/bash
# 06_count_exec.sh —— 统计当前目录下可执行文件的个数
# 用法: bash 06_count_exec.sh

count=0

for i in *
do
    if test -x "$i"
    then
        count=`expr $count + 1`
    fi
done

echo "Total of $count files executable"
