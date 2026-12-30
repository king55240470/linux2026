#!/bin/bash
# 实验二 3.4  计算当前目录下可执行文件的个数
# 用法：./count_exe.sh

count=0
for i in *
do
    if test -x "$i" -a -f "$i"
    then
        count=`expr $count + 1`     # 注意：+ 两侧一定要有空格
    fi
done

echo "Total of $count files executable"
