#!/bin/bash
# 07_prime.sh —— 用函数判断一个数是否为素数
# 用法: bash 07_prime.sh <整数>

prime()
{
    flag=1
    j=2

    # 1 和负数不是素数, 指导书的原函数会误判, 这里补上边界判断
    if [ $1 -le 1 ]
    then
        return 0
    fi

    while [ $j -le `expr $1 / 2` ]
    do
        if [ `expr $1 % $j` -eq 0 ]
        then
            flag=0
            break
        fi
        j=`expr $j + 1`
    done

    if [ $flag -eq 1 ]
    then
        return 1        # 返回 1 表示是素数
    else
        return 0
    fi
}

if [ $# -ne 1 ]
then
    echo "用法: $0 <整数>"
    exit 1
fi

prime $1

if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
