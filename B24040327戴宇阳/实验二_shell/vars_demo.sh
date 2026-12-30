#!/bin/bash
# 实验二 1. 局部变量和环境变量
# 演示：局部变量只在当前 shell 有效，export 之后才进入子 shell

var1="welcome to use local variable"
var2="I am global varible"
export var2

echo "===== 父 shell ====="
echo "var1 = $var1"
echo "var2 = $var2"

echo
echo "===== 进入子 bash ====="
bash <<'EOF'
echo "var1 = $var1   <- 局部变量，子 shell 中取不到"
echo "var2 = $var2   <- 环境变量，子 shell 中可以继承"
EOF

echo
echo "===== 退回到父 shell ====="
echo "var1 = $var1"
echo "var2 = $var2"
