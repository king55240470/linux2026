#!/bin/bash
# MySQL 服务器自测脚本 —— 在 Ubuntu 24.04 上运行：bash selftest.sh
# 姓名：李昊达  学号：B24040216
set -u
DB_USER="lihaoda"
DB_PASS="Lihaoda@0216"
DB_NAME="linux2026"

echo "=== MySQL 服务器自测   李昊达 B24040216 ==="
echo
echo "--- 1. 服务状态与端口 ---"
systemctl is-active mysql || { echo "mysql 未运行，请先 sudo systemctl start mysql"; exit 1; }
mysql --version
sudo ss -tlnp | grep 3306 || true
echo
echo "--- 2. 数据库与表 ---"
mysql -u"$DB_USER" -p"$DB_PASS" -D "$DB_NAME" -e "SELECT id, sno, name, major FROM students;" 2>/dev/null || echo "（尚未建表，请先按文档创建）"
echo
echo "--- 3. 用户与授权 ---"
mysql -u"$DB_USER" -p"$DB_PASS" -e "SELECT user, host, plugin FROM mysql.user WHERE user='lihaoda';" 2>/dev/null || true
echo
echo "--- 4. 错误密码应被拒绝 ---"
mysql -u "$DB_USER" -p"wrong-pass" -D "$DB_NAME" -e "SELECT 1;" 2>&1 | grep -o "Access denied.*" || true
echo
echo "--- 5. 远程监听配置 ---"
grep -E "^bind-address" /etc/mysql/mysql.conf.d/mysqld.cnf || true
echo "=== 自测结束 ==="
