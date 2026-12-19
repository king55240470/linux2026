#!/bin/bash
# 实验二  1. 局部变量和环境变量
# 用法：在 Linux 里执行  bash exp2_1_var_scope.sh
# 作用：一次性演示"局部变量 vs 环境变量"以及子 shell 的继承关系

var1="welcome to use local variable"
var2="I am global varible"

echo "=== 1) 定义局部变量 ==="
echo "var1 = $var1"
echo "var2 = $var2"

echo
echo "=== 2) 把 var2 导出为环境变量 ==="
export var2
echo "已执行：export var2"

echo
echo "=== 3) 进入子 shell（相当于在交互界面里输入 bash）==="
bash -c '
echo "子 shell 里的 var1 = [$var1]   <-- 空：局部变量不会传给子 shell"
echo "子 shell 里的 var2 = [$var2]   <-- 有值：环境变量会传给子 shell"
'

echo
echo "=== 4) 退出子 shell，回到父 shell ==="
echo "父 shell 里的 var1 = [$var1]"
echo "父 shell 里的 var2 = [$var2]"

echo
echo "=== 5) 查看环境变量表，确认 var2 已被导出 ==="
env | grep '^var2='
