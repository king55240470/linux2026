#!/bin/bash
# 01_variables.sh —— 局部变量与环境变量的区别
# 用法: bash 01_variables.sh

var1="welcome to use local variable"
var2="I am global variable"

echo "== 定义后，父 shell 中 =="
echo "var1 = $var1"
echo "var2 = $var2"
echo

# 把 var2 导出为环境变量，子进程才能看到
export var2

echo "== 进入子 bash 后 =="
bash -c 'echo "var1 = ${var1:-（空，子进程取不到）}"; echo "var2 = $var2"'
echo

echo "== 退出子 bash，回到父 shell =="
echo "var1 = $var1"
echo "var2 = $var2"
