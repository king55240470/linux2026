#!/bin/sh
# 输入两个数，比较大小
if [ $# -eq 2 ]; then
	first=$1
	second=$2
else
	echo "Enter the first integer:"
	read first
	echo "Enter the second integer:"
	read second
fi
if [ "$first" -gt "$second" ]
then
	echo "$first is greater than $second"
elif [ "$first" -lt "$second" ]
then
	echo "$first is less than $second"
else
	echo "$first is equal to $second"
fi