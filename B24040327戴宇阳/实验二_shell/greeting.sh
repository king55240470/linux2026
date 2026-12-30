#!/bin/bash
# 实验二 3.1  根据系统时间判断上午、下午还是晚上
# 用法：./greeting.sh

hour=$(date +%H)                 # 注意：date 与 +%H 之间必须有空格
echo "当前时间：$(date '+%Y-%m-%d %H:%M:%S')"

case $hour in
    0[1-9]|1[01])                # 01 ~ 11 点
        echo "Good morining !!"
        ;;
    1[2-7])                      # 12 ~ 17 点
        echo "Good afternoon !!"
        ;;
    *)                           # 其余时间
        echo "Good evening !! "
        ;;
esac
