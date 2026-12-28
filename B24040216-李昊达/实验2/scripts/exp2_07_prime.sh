#!/bin/bash
# ============================================================
# 实验二 · 3.5 判断一个数是否为素数（函数实现）
# 姓名：李昊达    学号后四位：0216
# 用法：bash exp2_07_prime.sh 17
# 约定：沿用题目给出的返回码约定——return 1 表示是素数，return 0 表示不是素数。
# ============================================================

echo "================================================================"
echo " 实验二 · 素数判断   姓名：李昊达   学号后四位：0216"
echo "================================================================"

prime()
{
    local n=$1
    # 小于 2 的整数不是素数（题目原代码未覆盖 1，这里补上）
    if [ "$n" -lt 2 ]; then
        return 0
    fi

    local flag=1
    local j=2
    while [ "$j" -le `expr "$n" / 2` ]
    do
        if [ `expr "$n" % "$j"` -eq 0 ]
        then
            flag=0
            break
        fi
        j=`expr $j + 1`
    done

    if [ $flag -eq 1 ]
    then
        return 1
    else
        return 0
    fi
}

if [ $# -ne 1 ]; then
    echo "Usage: bash $0 <integer>"
    exit 1
fi

prime "$1"
if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
