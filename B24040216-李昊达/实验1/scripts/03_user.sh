#!/bin/bash
# ============================================================
# 实验一（3）用户管理 演示脚本
# 姓名：李昊达    学号后四位：0216
# 用法：以当前登录用户（如 lihaoda）执行 bash 03_user.sh
# 注意：过程中会调用 sudo，需要输入当前用户的密码；
#       adduser 会要求为新用户 NY0216 设置密码，请按提示输入。
# ============================================================

echo "================================================================"
echo " Linux 实验一 · 用户管理   姓名：李昊达   学号后四位：0216"
echo "================================================================"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
HOST="$(hostname)"
CUR="$(whoami)"

run() {
    printf '\n\033[1;32m%s@%s\033[0m:\033[1;34m%s\033[0m$ %s\n' \
        "$CUR" "$HOST" "$(pwd | sed "s|^$HOME|~|")" "$1"
    eval "$1"
}

show_root() {
    printf '\n\033[1;31mroot@%s\033[0m:\033[1;34m~#\033[0m %s\n' "$HOST" "$1"
}

show_user() {
    printf '\n\033[1;32mNY0216@%s\033[0m:\033[1;34m~$ %s\n' "$HOST" "$1"
}

run 'whoami'

echo
if [ "$CUR" = "root" ]; then
    echo "[警告] 当前已经是 root 用户，建议改用普通用户运行本脚本，才能完整演示 sudo su root 的过程。"
fi
printf '\n\033[1;32m%s@%s\033[0m:\033[1;34m~$ sudo su root\n' "$CUR" "$HOST"
if ! sudo -v; then
    echo "[错误] sudo 验证失败，无法继续。" >&2
    exit 1
fi

# 1. 创建 student 组
if getent group student >/dev/null 2>&1; then
    echo "[提示] 用户组 student 已存在，跳过 groupadd。"
else
    show_root 'groupadd student'
    sudo groupadd student
fi

# 2. 确认已获得 root 权限
show_root 'whoami'
printf 'root\n'

# 3. 创建用户 NY0216（密码与用户信息按提示输入）
if id NY0216 >/dev/null 2>&1; then
    echo "[提示] 用户 NY0216 已存在，跳过 adduser。"
else
    show_root 'adduser NY0216'
    sudo adduser NY0216 || { echo "[错误] adduser 失败，已终止。" >&2; exit 1; }
fi

# 4. 把 NY0216 的主组改为 student
show_root 'usermod -g student NY0216'
sudo usermod -g student NY0216

# 5. 切换到 NY0216，创建文件并查看属性
echo
echo "[提示] 下面以 NY0216 身份执行（等价于 su NY0216 后的操作）："
show_user 'cd ~'
sudo -u NY0216 -H bash -c 'cd ~'
show_user 'touch NY0216.txt'
sudo -u NY0216 -H bash -c 'cd ~ && touch NY0216.txt'
show_user 'ls -l'
sudo -u NY0216 -H bash -c 'cd ~ && ls -l'

# 6. 为 NY0216 准备后续步骤的脚本（放在 /tmp/exp1_lab，任意用户可读）
sudo mkdir -p /tmp/exp1_lab
sudo cp -f "$SCRIPT_DIR/04_permission.sh" "$SCRIPT_DIR/05_other.sh" /tmp/exp1_lab/
sudo chmod 755 /tmp/exp1_lab /tmp/exp1_lab/04_permission.sh /tmp/exp1_lab/05_other.sh
sudo chown -R NY0216:student /tmp/exp1_lab

cat <<'EOF'

================================================================
 用户管理部分完成！请继续手动执行（后续步骤需在 NY0216 身份下进行）：

     su - NY0216                      # 输入刚才给 NY0216 设置的密码
     bash /tmp/exp1_lab/04_permission.sh
     bash /tmp/exp1_lab/05_other.sh

 截图时请让终端中同时出现上面的姓名、学号信息。
================================================================
EOF
