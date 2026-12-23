#!/bin/bash
# ============================================================
# 实验三 C 程序设计 · 一键编译并演示
# 姓名：李昊达    学号后四位：0216
# 运行环境：Ubuntu 22.04 LTS（需已安装 gcc、make）
# 用法：bash run_all.sh
# ============================================================

cd "$(dirname "$0")" || exit 1

echo "################################################################"
echo "#  实验三 C 程序设计实验 · 姓名：李昊达    学号后四位：0216"
echo "#  编译器：$(gcc --version | head -n 1)"
echo "#  Make  ：$(make --version | head -n 1)"
echo "################################################################"

for d in 1_showfile 2_listdir 3_chdir; do
    echo
    echo "========== make -C $d =========="
    make -C "$d" clean
    make -C "$d"
done

echo
echo "========== （1）showfile：显示 sample.txt 的内容 =========="
./1_showfile/showfile 1_showfile/sample.txt

echo
echo "========== （2）listdir：显示 2_listdir 目录下的文件名 =========="
./2_listdir/listdir 2_listdir

echo
echo "========== （3）changedir：切换到 /tmp =========="
echo "调用前 shell 的当前目录：$(pwd)"
./3_chdir/changedir /tmp
echo "程序退出后 shell 的当前目录：$(pwd)   （未改变，说明 chdir 只影响进程自身）"

echo
echo "========== make clean：删除中间文件 .o 与可执行文件 =========="
for d in 1_showfile 2_listdir 3_chdir; do
    make -C "$d" clean
done
echo
echo "清理后各目录内容："
ls -l 1_showfile 2_listdir 3_chdir

echo
echo "全部演示结束。"
