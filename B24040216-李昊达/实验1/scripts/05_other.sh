#!/bin/bash
# ============================================================
# 实验一（5）其它管理：tar 归档压缩、grep 正则匹配
# 姓名：李昊达    学号后四位：0216
# 用法：先 su - NY0216，再执行 bash /tmp/exp1_lab/05_other.sh
# ============================================================

echo "================================================================"
echo " Linux 实验一 · 其它管理   姓名：李昊达   学号后四位：0216"
echo " 当前用户：$(whoami)        当前目录：$(pwd)"
echo "================================================================"

show_cmd() {
    printf '\n\033[1;32m%s@%s\033[0m:\033[1;34m%s\033[0m$ %s\n' \
        "$(whoami)" "$(hostname)" "$(pwd | sed "s|^$HOME|~|")" "$1"
}

run() {
    show_cmd "$1"
    eval "$1"
}

cd "$HOME" || exit 1

# 清理上一次演示的产物，保证归档输出清晰
if [ -e "$HOME/others" ] || [ -e "$HOME/backup.tar.gz" ]; then
    echo "[提示] 清理上次演示生成的 ~/others 与 ~/backup.tar.gz"
    rm -rf "$HOME/others" "$HOME/backup.tar.gz"
fi
rm -f "$HOME/textfile"

# ---------- tar 归档、压缩、解压 ----------
run 'mkdir others'
run 'cd others'
run 'touch file1.txt file2.txt'
run 'ls'
run 'cd ~'
run 'tar -czvf backup.tar.gz others'
run 'ls -l'
run 'tar -xzvf backup.tar.gz'
run 'ls -l'

# ---------- 创建 textfile ----------
show_cmd "cat > textfile <<'EOF'"
cat > "$HOME/textfile" <<'EOF'
no, I study in njupt.
this line ends with 00
this line ends with .00
I am 25 years old.
He is 15. It is 16.00
wy is the short of my name.
EOF
run 'cat textfile'

# ---------- grep 正则匹配 ----------
run "grep '^n' textfile"
run "grep '\.00$' textfile"
run "grep '5\..' textfile"
run "grep '^[wy]' textfile"

echo
echo "[完成] 归档与正则匹配演示结束。"
