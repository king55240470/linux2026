#!/bin/bash
# Nginx Web 服务器自测脚本 —— 在 Ubuntu 24.04 上运行：bash selftest.sh
# 姓名：李昊达  学号：B24040216
set -u
SITE_DIR="/var/www/lihaoda"
SITE_CONF="/etc/nginx/sites-available/lihaoda.conf"

echo "=== Nginx Web 服务器自测   李昊达 B24040216 ==="
echo
echo "--- 1. 服务状态与版本 ---"
nginx -v 2>&1
systemctl is-active nginx || { echo "nginx 未运行，请先 sudo systemctl start nginx"; exit 1; }
sudo ss -tlnp | grep nginx || true
echo
echo "--- 2. 语法检查 ---"
sudo nginx -t 2>&1
echo
echo "--- 3. 默认站点 ---"
curl -I -s http://127.0.0.1 | head -n 3
echo
echo "--- 4. 虚拟主机（8080） ---"
curl -s http://127.0.0.1:8080/ | grep -E "姓名|B24040216" || echo "（站点尚未部署）"
echo "首页状态码   : $(curl -o /dev/null -s -w '%{http_code}' http://127.0.0.1:8080/)"
echo "不存在页面   : $(curl -o /dev/null -s -w '%{http_code}' http://127.0.0.1:8080/not-exist)"
echo "隐藏文件     : $(curl -o /dev/null -s -w '%{http_code}' http://127.0.0.1:8080/.bashrc)"
echo "gzip 响应头  : $(curl -I -s -H 'Accept-Encoding: gzip' http://127.0.0.1:8080/ | grep -i 'content-encoding' | tr -d '\r')"
echo
echo "--- 5. 站点文件 ---"
ls -l "$SITE_DIR" 2>/dev/null || echo "目录 $SITE_DIR 不存在"
[ -f "$SITE_CONF" ] && echo "虚拟主机配置：$SITE_CONF 已存在" || echo "缺少 $SITE_CONF"
echo "=== 自测结束 ==="
