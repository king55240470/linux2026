#!/bin/bash
# 判断当前时间是上午、下午还是晚上
if [ -n "$1" ]; then
    hour=$1
else
    hour=`date +%H`
fi
case $hour in
    0[1-9] | 1[01] )
        echo "Good morining !!"
        ;;
    1[2-9] )
        echo "Good afternoon !!"
        ;;
    * )
        echo "Good evening !! "
        ;;
esac
