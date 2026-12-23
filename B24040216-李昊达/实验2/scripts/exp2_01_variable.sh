#!/bin/bash
# ============================================================
# 实验二 · 1. 局部变量和环境变量
# 姓名：李昊达    学号后四位：0216
# 说明：var1 为局部（shell）变量，export 后的 var2 为环境变量。
#      子 bash 只能继承环境变量，因此 var1 为空、var2 有值。
# ============================================================

echo "================================================================"
echo " 实验二 · 局部变量与环境变量   姓名：李昊达   学号后四位：0216"
echo "================================================================"

var1="welcome to use local variable"
var2="I am global varible"

echo
echo "$ var1=\"welcome to use local variable\""
echo "$ var2=\"I am global varible\""
echo "$ export var2"
export var2

echo
echo "当前 shell 中："
echo "var1 = $var1"
echo "var2 = $var2"

echo
echo "进入子 bash 后（bash -c '...' 等价于在子 bash 中执行）："
bash -c 'echo "var1 = $var1"'
bash -c 'echo "var2 = $var2"'

echo
echo "退出子 bash，回到当前 shell："
echo "var1 = $var1"
echo "var2 = $var2"
echo
echo "[结论] var1 未导出，子 bash 中为空；var2 已 export，子 bash 中仍可见。"
