#!/bin/bash
# 实验二 2：引号的作用
# 在实验二目录下执行，演示通配符、单引号、双引号、反引号展开后的差异。

echo "===== 1. echo * 与 echo \"*\" ====="
echo "命令: echo *"
echo *
echo '命令: echo "*"'
echo "*"

echo
echo "===== 2. var3=\"*\" 后的三种写法 ====="
var3="*"
echo '命令: echo $var3'
echo $var3
echo '命令: echo "$var3"'
echo "$var3"
echo "命令: echo '\$var3'"
echo '$var3'

echo
echo "===== 3. 反引号命令替换 ====="
var4=`ls -l`
echo '命令: echo "$var4"'
echo "$var4"

echo
echo "===== 4. 变量中保存命令名 ====="
var5=ls
echo '命令: echo "\`$var5\`"'
echo "\`$var5\`"
