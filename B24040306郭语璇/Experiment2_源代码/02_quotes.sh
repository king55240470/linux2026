#!/bin/bash
# 02_quotes.sh —— 单引号、双引号、反引号的作用
# 用法: bash 02_quotes.sh

echo "== 通配符是否被展开 =="
echo "echo *      ->" *
echo 'echo "*"    ->' "*"

var3="*"
echo 'echo $var3  ->' $var3
echo 'echo "$var3" ->' "$var3"
echo "echo '\$var3' ->" '$var3'

echo
echo "== 反引号：命令替换 =="
var4=`ls -l | head -3`
echo 'var4=`ls -l | head -3`'
echo "$var4"

echo
echo "== 变量里存命令名，再用反引号执行 =="
var5=ls
echo 'echo "`$var5`" ->'
echo "`$var5`"
