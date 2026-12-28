#!/bin/bash
# OpenSSH 服务器自测脚本 —— 在 Ubuntu 24.04 上运行：bash selftest.sh
# 姓名：李昊达  学号：B24040216
set -u

echo "=== OpenSSH 服务器自测   李昊达 B24040216 ==="
echo
echo "--- 1. 服务状态与版本 ---"
systemctl is-active ssh || { echo "ssh 未运行，请先 sudo apt install -y openssh-server"; exit 1; }
ssh -V 2>&1
sudo ss -tlnp | grep ":22" || true
echo
echo "--- 2. 配置有效性 ---"
sudo sshd -t && echo "sshd config syntax ok"
echo
echo "--- 3. 生效的关键配置 ---"
sudo sshd -T 2>/dev/null | grep -E "^(port|permitrootlogin|passwordauthentication|pubkeyauthentication|maxauthtries|allowusers) " || true
echo
echo "--- 4. 本机地址 ---"
ip -4 -o addr show scope global | awk '{print $2, $4}'
echo
echo "--- 5. 密钥文件 ---"
[ -f "$HOME/.ssh/id_ed25519" ] && ls -l "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_ed25519.pub" || echo "尚未生成密钥（ssh-keygen -t ed25519 -C \"lihaoda@B24040216\"）"
ls -ld "$HOME/.ssh" "$HOME/.ssh/authorized_keys" 2>/dev/null || true
echo
echo "建议在 Windows 主机执行： ssh lihaoda@<虚拟机IP>"
echo "=== 自测结束 ==="
