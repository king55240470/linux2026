#!/bin/bash
# 判断当前时间是上午、下午还是晚上
hour=`date +%H`
case $hour in
	0[1-9] | 1[01] )
		echo "Good morning !!"
		;;
	1[234567] )
		echo "Good afternoon !!"
		;;
	* )
		echo "Good evening !!"
		;;
esac