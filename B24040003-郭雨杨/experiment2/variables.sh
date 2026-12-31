#!/bin/bash
# 清除外部环境中可能已经导出的同名变量。
unset var1 var2
var1="welcome to use local variable"
var2="I am global varible"
export var2

echo "Child Bash"
bash <<'CHILD'
echo "var1=<$var1>"
echo "var2=<$var2>"
exit
CHILD

echo "Parent Bash"
echo "var1=<$var1>"
echo "var2=<$var2>"
