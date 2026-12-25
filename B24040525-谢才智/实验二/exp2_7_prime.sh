#!/bin/bash
# 实验二 3-5：判断一个数是否是素数（函数实现）
# 用法：./exp2_7_prime.sh 17

prime()
{
    flag=1

    if [ "$1" -lt 2 ]
    then
        flag=0
        return 0
    fi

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
    echo "Usage: $0 <integer>"
    exit 1
fi

prime $1

if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
