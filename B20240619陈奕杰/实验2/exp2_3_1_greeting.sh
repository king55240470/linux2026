#!/bin/bash
# 实验二  3-1  根据当前时间输出问候语（case 语句）
# 用法：bash exp2_3_1_greeting.sh
# 说明：date +%H 取当前小时（00-23），再用 case 分成上午 / 下午 / 晚上

hour=`date +%H`

echo "当前时间：$(date +%H:%M)"

case $hour in
    0[1-9] | 1[01] )
        echo "Good morning !!"
        ;;
    1[2-7] )
        echo "Good afternoon !!"
        ;;
    * )
        echo "Good evening !!"
        ;;
esac
