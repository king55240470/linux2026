#!/bin/bash
# 实验二 3.(1) 获得系统时间，判断是上午、下午还是晚上（case 语句）
# 学号: B24040611  姓名: 汗巴尔·哈尔恒

hour=`date +%H`
echo "当前小时: $hour"

case $hour in
  0[1-9]|1[01])
    echo "Good morning !!"
    ;;
  1[234567])
    echo "Good afternoon !!"
    ;;
  *)
    echo "Good evening !! "
    ;;
esac
