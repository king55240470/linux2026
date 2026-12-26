#!/usr/bin/env bash
# Ubuntu 24.04 课堂环境。只检查本机，不改配置，不提供凭据。
set -uo pipefail
export LC_ALL=C

check_one() {
    local name=$1 reply
    case "$name" in
        ssh)
            systemctl is-active --quiet ssh.service ||
                systemctl is-active --quiet ssh.socket || return 1
            reply=$(timeout 4 bash -c 'IFS= read -r line < /dev/tcp/127.0.0.1/22 && printf "%s" "$line"') || return 1
            [[ $reply == SSH-2.0-* ]] ;;
        nginx)
            systemctl is-active --quiet nginx.service || return 1
            reply=$(curl -q --noproxy '*' -fsS --max-time 4 -w '\n%{http_code}' http://127.0.0.1/) || return 1
            [[ $reply == *$'\n200' && $reply == *'hello, njupt'* ]] ;;
        mysql)
            systemctl is-active --quiet mysql.service || return 1
            # 读取本地 Unix 套接字的 4 字节包头和 1 字节协议版本，不发起登录。
            timeout 5 python3 -I - <<'PY'
import socket
with socket.socket(socket.AF_UNIX) as client:
    client.settimeout(3)
    client.connect('/run/mysqld/mysqld.sock')
    with client.makefile('rb') as stream:
        header = stream.read(5)
    ok = len(header) == 5 and header[3:] == bytes([0, 10])
    raise SystemExit(0 if ok else 1)
PY
            ;;
        redis)
            systemctl is-active --quiet redis-server.service || return 1
            # 按课堂要求，匿名 PING 应当被拒绝，不读取环境中的认证配置。
            timeout 5 python3 -I - <<'PY'
import socket
with socket.create_connection(('127.0.0.1', 6379), timeout=3) as client:
    client.sendall(b'PING\r\n')
    with client.makefile('rb') as stream:
        line = stream.readline(512)
    raise SystemExit(0 if line.startswith(b'-NOAUTH ') else 1)
PY
            ;;
    esac
}
if (( $# > 1 )); then exit 2; fi
case ${1:-all} in
    all) set -- ssh nginx mysql redis ;;
    ssh|nginx|mysql|redis) ;;
    *) echo "Usage: bash selftest.sh [all|ssh|nginx|mysql|redis]" >&2; exit 2 ;;
esac
status=0
for service do
    if check_one "$service"; then
        echo "PASS $service"
    else
        echo "FAIL $service (check unit, client tools and classroom configuration)" >&2
        status=1
    fi
done
exit "$status"
