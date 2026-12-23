#!/bin/bash
# ============================================================
# Linux 服务器一体化搭建脚本（SSH + Nginx + vsftpd）
# 适用系统：Ubuntu 26.04 LTS
# 作者：黄景煊  学号：B24040326
# 用法：以 root 权限执行  bash provision_servers.sh
# ============================================================
set -e

export DEBIAN_FRONTEND=noninteractive

echo "########## 0. 更新软件源 ##########"
apt-get update

# ------------------------------------------------------------
# 1. SSH 服务器（openssh-server）
# ------------------------------------------------------------
echo "########## 1. 搭建 SSH 服务器 ##########"
apt-get install -y openssh-server
mkdir -p /run/sshd
sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl enable ssh
systemctl restart ssh

# ------------------------------------------------------------
# 2. Nginx Web 服务器
# ------------------------------------------------------------
echo "########## 2. 搭建 Nginx Web 服务器 ##########"
apt-get install -y nginx
systemctl enable nginx
systemctl restart nginx
# 自定义测试首页（实际页面见 configs/index.html）
if [ -f ./configs/index.html ]; then
    cp ./configs/index.html /var/www/html/index.html
fi
chmod 644 /var/www/html/index.html
systemctl reload nginx

# ------------------------------------------------------------
# 3. vsftpd FTP 服务器
# ------------------------------------------------------------
echo "########## 3. 搭建 vsftpd FTP 服务器 ##########"
apt-get install -y vsftpd
cp -n /etc/vsftpd.conf /etc/vsftpd.conf.orig || true
if [ -f ./configs/vsftpd.conf ]; then
    cp ./configs/vsftpd.conf /etc/vsftpd.conf
fi
systemctl enable vsftpd
systemctl restart vsftpd

# 若启用 ufw 防火墙，则放行所需端口
if command -v ufw >/dev/null 2>&1 && ufw status | grep -q active; then
    ufw allow 22/tcp
    ufw allow 80/tcp
    ufw allow 21/tcp
    ufw allow 40000:40100/tcp
fi

# ------------------------------------------------------------
# 4. 验证结果
# ------------------------------------------------------------
echo "########## 4. 端口监听验证 ##########"
ss -tlnp | grep -E ':(22|80|21)\b'
echo "########## 全部搭建完成 ##########"
