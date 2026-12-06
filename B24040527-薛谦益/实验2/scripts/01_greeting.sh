#!/bin/bash
# 3-1 取得系统时间的小时数，用 case 判断上午 / 下午 / 晚上
# 说明：可选参数 $1 仅用于验证各分支；不传参数时取系统当前小时
hour=${1:-$(date +%H)}
case $hour in
    0[1-9] | 1[01] )    echo "Good morining !!"  ;;
    1[234567] )          echo "Good afternoon !!" ;;
    * )                  echo "Good evening !! "  ;;
esac
