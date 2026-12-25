#!/bin/bash
# 实验二 3-1：获得系统时间，判断是上午、下午还是晚上
# 用法：./exp2_3_greeting.sh          （按当前系统时间判断）
#       ./exp2_3_greeting.sh 09      （可传入两位小时数用于测试各分支）

hour="${1:-$(date +%H)}"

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
