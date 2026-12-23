#!/bin/bash
# 实验二：根据当前时间判断上午/下午/晚上
hour=$(date +%H)
if [ "$hour" -ge 1 ] && [ "$hour" -le 11 ]; then
    echo "Good morning !!"
elif [ "$hour" -ge 12 ] && [ "$hour" -le 17 ]; then
    echo "Good afternoon !!"
else
    echo "Good evening !!"
fi
