#!/bin/bash
# 比较通配符、双引号和单引号。
echo *
echo "*"
var3="*"
echo $var3
echo "$var3"
echo '$var3'

# 用反引号执行命令，用双引号保留输出中的换行。
var4=`ls -l`
echo "$var4"
var5=ls
echo "`$var5`"
