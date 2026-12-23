#!/bin/bash
# 实验二：统计当前目录下可执行文件的个数
count=0
for i in *; do
    if [ -f "$i" ] && [ -x "$i" ]; then
        count=$((count + 1))
    fi
done
echo "Total of $count files executable"
