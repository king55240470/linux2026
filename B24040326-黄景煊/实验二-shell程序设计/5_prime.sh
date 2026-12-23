#!/bin/bash
# ============================================================
# 脚本 5：把“判断一个数是否为素数”写成函数 prime 并调用
# 知识点：函数定义与调用、while 循环、return 返回值、$? 取返回值
# 用法： bash 5_prime.sh <整数>
# ============================================================

prime()
{
    flag=1
    j=2

    while [ $j -le $(expr $1 / 2) ]
    do
        if [ $(expr $1 % $j) -eq 0 ]
        then
            flag=0
            break
        fi
        j=$(expr $j + 1)
    done

    if [ $flag -eq 1 ]
    then
        return 1      # 是素数，返回 1
    else
        return 0      # 不是素数，返回 0
    fi
}

# 调用函数，$1 为执行脚本时传入的整数参数
prime "$1"

if [ $? -eq 1 ]
then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
