#!/bin/bash
# 实验二 1：局部变量与环境变量
# 局部变量 var1 不会传给子进程；用 export 导出后的 var2 会传给子 bash。

var1="welcome to use local variable"
var2="I am global variable"

echo "===== 父 shell 中 ====="
echo "var1 = $var1"
echo "var2 = $var2"

export var2

echo "===== 子 bash 中（var1 不显示，var2 显示）====="
bash -c 'echo "var1 = $var1"'
bash -c 'echo "var2 = $var2"'
