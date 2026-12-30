#!/bin/bash
# 实验二 2. 引号的作用
# 双引号：抑制通配符展开，但仍做变量替换
# 单引号：什么都不做，原样输出
# 反引号：命令替换

echo '===== 1) echo *   通配符被 shell 展开 ====='
echo *

echo
echo '===== 2) echo "*"   双引号抑制通配符，原样输出 * ====='
echo "*"

echo
echo '===== 3) var3="*" ====='
var3="*"
echo '--- echo $var3   （变量替换后又做一次通配符展开）---'
echo $var3
echo '--- echo "$var3"  （双引号抑制第二次展开，输出 *）---'
echo "$var3"
echo '--- echo '"'"'$var3'"'"'  （单引号原样输出 $var3）---'
echo '$var3'

echo
echo '===== 4) 反引号命令替换：var4=`ls -l` ====='
var4=`ls -l`
echo "$var4"

echo
echo '===== 5) 变量里存命令名：var5=ls，反引号执行它 ====='
var5=ls
echo "`$var5`"
