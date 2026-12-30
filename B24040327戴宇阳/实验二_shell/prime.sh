#!/bin/bash
# 实验二 3.5  判断一个数是否为素数（写成函数并调用）
# 用法：./prime.sh 17

# 函数：是素数返回 1，否则返回 0
prime()
{
    if [ $1 -lt 2 ]              # 0、1 以及负数都不是素数
    then
        return 0
    fi

    flag=1
    j=2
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
        return 1
    else
        return 0
    fi
}

if [ $# -ne 1 ]
then
    echo "用法：$0 <一个正整数>"
    exit 1
fi

prime $1
if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
