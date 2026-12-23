#!/bin/bash
# 离线注入的开机引导脚本：仅负责打通 SSH 救命通道
# 全部输出记录到日志，便于 SSH 登录后排查
exec > /var/log/bootstrap.log 2>&1
set -x

echo "=== bootstrap started at $(date) ==="

# 等待网络真正可用（最多约 90 秒）
ready=0
for i in $(seq 1 30); do
    if getent hosts archive.ubuntu.com >/dev/null 2>&1; then
        if ping -c 1 -W 2 archive.ubuntu.com >/dev/null 2>&1; then
            ready=1
            echo "network is ready after ${i} tries"
            break
        fi
    fi
    sleep 3
done
echo "network ready flag=$ready"

export DEBIAN_FRONTEND=noninteractive

# 重置 root 密码，确保可用已知密码登录
echo 'root:123456' | chpasswd
echo "root password set"

# 安装并配置 OpenSSH 服务端
apt-get update
apt-get install -y openssh-server

mkdir -p /run/sshd

# 允许 root 使用密码登录
if grep -q '^PermitRootLogin' /etc/ssh/sshd_config; then
    sed -i 's/^PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
else
    echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
fi

if grep -q '^PasswordAuthentication' /etc/ssh/sshd_config; then
    sed -i 's/^PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
else
    echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config
fi

systemctl enable ssh
systemctl restart ssh

echo "=== bootstrap finished at $(date) ==="
ss -tlnp | grep ':22' || true
touch /var/log/bootstrap.done
