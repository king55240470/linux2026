#!/bin/bash
# 03_greet.sh —— 根据系统时间判断上午、下午还是晚上
# 用法: bash 03_greet.sh

hour=`date +%H`

echo "现在时间: `date +%H:%M:%S`"

case $hour in
    0[1-9] | 1[01])
        echo "Good morning !!"
        ;;
    1[2-7])
        echo "Good afternoon !!"
        ;;
    *)
        echo "Good evening !!"
        ;;
esac
