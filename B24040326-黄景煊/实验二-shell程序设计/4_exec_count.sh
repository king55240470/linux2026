#!/bin/bash
# ============================================================
# 脚本 4：统计当前目录下可执行文件的个数
# 知识点：for 遍历当前目录、test -x 判断可执行权限、expr 算术运算
# ============================================================

count=0

for i in *
do
    if test -x "$i"
    then
        # 注意：expr 中 + 号两侧必须有空格
        count=$(expr $count + 1)
    fi
done

echo "Total of $count files executable"
