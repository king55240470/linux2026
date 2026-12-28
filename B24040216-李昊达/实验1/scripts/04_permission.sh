#!/bin/bash
# ============================================================
# 实验一（4）权限管理 演示脚本
# 姓名：李昊达    学号后四位：0216
# 用法：先 su - NY0216，再执行 bash /tmp/exp1_lab/04_permission.sh
# ============================================================

echo "================================================================"
echo " Linux 实验一 · 权限管理   姓名：李昊达   学号后四位：0216"
echo " 当前用户：$(whoami)        当前目录：$(pwd)"
echo "================================================================"

run() {
    printf '\n\033[1;32m%s@%s\033[0m:\033[1;34m%s\033[0m$ %s\n' \
        "$(whoami)" "$(hostname)" "$(pwd | sed "s|^$HOME|~|")" "$1"
    eval "$1"
}

cd "$HOME" || exit 1

# 清理上次演示残留的 demo，保证每次从新建空文件开始
rm -f "$HOME/demo"

run 'touch demo'
run 'ls -l demo'
run 'chmod 777 demo'
run 'ls -l demo'
run 'chmod a-x demo'
run 'ls -l demo'
run 'chmod go-w demo'
run 'ls -l demo'
run 'chmod g+w demo'
run 'ls -l demo'
run 'chmod a= demo'
run 'ls -l demo'
run 'chmod +t demo'
run 'ls -l demo'
run 'chmod u+s demo'
run 'ls -l demo'
run 'chmod u+rx demo'
run 'ls -l demo'
run 'chmod g+rws demo'
run 'ls -l demo'

echo
echo "[完成] demo 的最终权限见最后一次 ls -l 输出。"
