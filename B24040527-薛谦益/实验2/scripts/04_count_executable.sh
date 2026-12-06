#!/bin/bash
# 3-4 统计当前目录下可执行文件的个数
count=0
for i in *
do
    if test -x $i
    then
        count=`expr $count + 1`
    fi
done
echo Total of $count files executable
