#!/bin/bash
# ============================================================
# 实验一（2）文件操作 演示脚本
# 姓名：李昊达    学号后四位：0216
# 用法：bash 02_file.sh
# 说明：yourname 取姓名拼音 lihaoda，学号后四位取 0216
# ============================================================

echo "================================================================"
echo " Linux 实验一 · 文件操作   姓名：李昊达   学号后四位：0216"
echo "================================================================"

run() {
    printf '\n\033[1;32m%s@%s\033[0m:\033[1;34m%s\033[0m$ %s\n' \
        "$(whoami)" "$(hostname)" "$(pwd | sed "s|^$HOME|~|")" "$1"
    eval "$1"
}

run 'cd ~'
run 'touch lihaoda.txt'
run 'ls'
run 'echo "hello world" > 0216.txt'
run 'cat 0216.txt'
run 'cp lihaoda.txt 0216_copy.txt'
run 'mv lihaoda.txt 0216_newname.txt'
run 'ls'

echo
echo "[完成] 当前目录：$(pwd)"
