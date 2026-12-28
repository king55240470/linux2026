#!/bin/bash
# 实验二 1. 局部变量和环境变量
# 学号: B24040611  姓名: 汗巴尔·哈尔恒

# 定义局部变量 var1 和 var2
var1="welcome to use local variable"
var2="I am global variable"

# 将 var2 输出为环境变量（对子进程可见）
export var2

echo "===== 父 bash 中 ====="
echo "var1=$var1"
echo "var2=$var2"

echo "===== 进入子 bash 验证 ====="
# 子进程只能看到环境变量 var2，看不到局部变量 var1
bash -c 'echo "子 bash 中 var1=[$var1] (局部变量，不显示)"; echo "子 bash 中 var2=[$var2] (环境变量，显示)"'

echo "===== 退出子 bash 回到父 bash ====="
echo "var1=$var1"
echo "var2=$var2"
