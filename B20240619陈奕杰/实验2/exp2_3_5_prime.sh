#!/bin/bash
# 实验二  3-5  用函数判断一个数是不是素数（函数 + while）
# 用法：bash exp2_3_5_prime.sh 17

if [ $# -ne 1 ]
then
    echo "用法：bash $0 一个整数"
    exit 1
fi

prime()
{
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

prime $1

if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
