#!/bin/bash
# Redis 服务器自测脚本 —— 在 Ubuntu 24.04 上运行：bash selftest.sh
# 姓名：李昊达  学号：B24040216
set -u
REDIS_PASS="Lihaoda@0216"
CLI="redis-cli --no-auth-warning -a $REDIS_PASS"

echo "=== Redis 服务器自测   李昊达 B24040216 ==="
echo
echo "--- 1. 服务状态与版本 ---"
redis-server --version
systemctl is-active redis-server || { echo "redis-server 未运行，请先 sudo systemctl start redis-server"; exit 1; }
sudo ss -tlnp | grep 6379 || true
echo
echo "--- 2. 未认证访问应被拒绝 ---"
redis-cli ping 2>&1 | head -n 1
echo
echo "--- 3. 密码认证 ---"
$CLI ping
echo
echo "--- 4. 键值读写 ---"
$CLI SET name "李昊达" >/dev/null
$CLI SET sno "B24040216" >/dev/null
echo "GET name -> $($CLI GET name)"
echo "GET sno  -> $($CLI GET sno)"
echo "KEYS *   -> $($CLI KEYS '*' | tr '\n' ' ')"
echo "TTL name -> $($CLI TTL name)"
echo
echo "--- 5. 过期键演示 ---"
$CLI SET temp "0216" EX 30 >/dev/null
echo "TTL temp -> $($CLI TTL temp)"
echo
echo "--- 6. 关键配置 ---"
grep -E "^(bind|protected-mode|port|requirepass|maxmemory) " /etc/redis/redis.conf | sed -E 's/(requirepass ).*/\1******/'
echo
echo "--- 7. 服务端信息 ---"
$CLI INFO server | grep -E "^(redis_version|tcp_port|config_file)" || true
echo "=== 自测结束 ==="
