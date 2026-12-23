#!/bin/bash
# 实验二：判断一个数是否为素数（函数实现）
prime() {
    n=$1
    if [ "$n" -lt 2 ]; then
        return 0
    fi
    flag=1
    j=2
    while [ "$j" -le $((n / 2)) ]; do
        if [ $((n % j)) -eq 0 ]; then
            flag=0
            break
        fi
        j=$((j + 1))
    done
    if [ "$flag" -eq 1 ]; then
        return 1
    else
        return 0
    fi
}

if [ -z "$1" ]; then
    echo "Usage: $0 <number>"
    exit 1
fi
prime "$1"
if [ $? -eq 1 ]; then
    echo "$1 is a prime!"
else
    echo "$1 is not a prime!"
fi
