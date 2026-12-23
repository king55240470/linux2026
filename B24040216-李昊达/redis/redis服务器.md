# Redis 服务器配置与验证

> 姓名：李昊达　学号：B24040216　环境：Ubuntu 24.04 LTS（主机名 ubuntu，用户 lhd，IP 192.168.30.128）/ Redis 7.0.15

## 一、任务目标

在 Ubuntu 虚拟机中安装 Redis 服务，配置密码认证、监听地址与内存上限，使用 `redis-cli` 完成认证与键值读写，并验证远程连接；最后说明图形化客户端 RedisInsight 的连接参数。

## 二、安装与启动

```bash
sudo apt update
sudo apt install -y redis-server
redis-server --version
systemctl is-active redis-server
systemctl status redis-server --no-pager | head -n 4
sudo ss -tlnp | grep 6379
```

- `dpkg -l redis-server`：版本 `5:7.0.15-1ubuntu0.24.04.6`；
- `redis-server --version` 输出 `Redis server v=7.0.15 sha=00000000:0 malloc=jemalloc-5.3.0 bits=64 build=9d5b9ad0902a17d6`；
- `systemctl is-active redis-server` 返回 `active`；
- 修改配置后 `ss` 显示 `redis-server` 监听 `0.0.0.0:6379`。

## 三、配置 /etc/redis/redis.conf

修改 `/etc/redis/redis.conf`（修改前已备份为 `redis.conf.bak.orig`）中的关键条目：

```ini
bind 0.0.0.0
port 6379
protected-mode yes
daemonize yes
requirepass Lihaoda@0216
maxmemory 256mb
maxmemory-policy allkeys-lru
```

- `bind 0.0.0.0`：允许从虚拟机外访问（配合云主机/NAT 网段）；
- `requirepass`：开启密码认证，未认证的客户端会被拒绝；
- `maxmemory 256mb` 与 `allkeys-lru`：限制最大内存并按 LRU 淘汰。

保存后重启服务：

```bash
sudo systemctl restart redis-server
systemctl is-active redis-server
```

## 四、密码认证与键值操作

未设置客户端认证时直接 `ping` 会被拒绝，随后通过 `REDISCLI_AUTH` 环境变量提供密码（也可用 `-a` 参数）：

```bash
redis-cli ping
export REDISCLI_AUTH='Lihaoda@0216'
redis-cli ping
redis-cli SET name "李昊达"
redis-cli SET sno B24040216
redis-cli --raw GET name
redis-cli --raw GET sno
redis-cli KEYS '*'
redis-cli TTL name
redis-cli SET temp 0216 EX 30
redis-cli TTL temp
```

实际结果（图 2）：

- 未认证：`(error) NOAUTH Authentication required.`；
- `export REDISCLI_AUTH='Lihaoda@0216'` 后 `redis-cli ping` 返回 `PONG`；
- `SET` 均返回 `OK`；`GET name` 输出 `李昊达`，`GET sno` 输出 `B24040216`；
- `KEYS *` 列出 `name`、`sno` 两个键；
- `TTL name` 返回 `(integer) -1`（未设置过期时间）；
- `SET temp 0216 EX 30` 后 `TTL temp` 返回 `(integer) 30`，验证过期时间生效。

## 五、远程连接验证

虚拟机已监听 `0.0.0.0:6379` 并放行 `ufw allow 6379/tcp`，通过 IP `192.168.30.128` 进行远程连接测试（结果见图 3）：

```bash
export REDISCLI_AUTH='Lihaoda@0216'
redis-cli -h 192.168.30.128 -p 6379 ping
redis-cli -h 192.168.30.128 -p 6379 GET sno
redis-cli -h 192.168.30.128 -p 6379 INFO server | grep -E 'redis_version|tcp_port'
redis-cli CONFIG GET maxmemory
redis-cli CONFIG GET maxmemory-policy
```

实际结果：

- 远程 `ping` 返回 `PONG`，`GET sno` 返回 `"B24040216"`；
- `INFO server` 显示 `redis_version:7.0.15`、`tcp_port:6379`；
- `CONFIG GET maxmemory` 返回 `268435456`（256 MB），`maxmemory-policy` 为 `allkeys-lru`。

## 六、图形化客户端 RedisInsight（可选）

在 Windows 主机安装 RedisInsight 后新建 Redis 连接，参数如下：

| 参数 | 值 |
| --- | --- |
| Host | 192.168.30.128 |
| Port | 6379 |
| Username | default |
| Password | Lihaoda@0216 |
| 连接名称 | linux2026-B24040216 |

连接成功后可在 Browser 中看到 `name`、`sno`（以及带过期时间的 `temp`）等键。

## 七、运行截图

![安装与启动](images/01-安装与启动.png)

![认证与键值操作](images/02-认证与键值操作.png)

![远程连接验证](images/03-远程连接验证.png)

> 以上截图均在 Ubuntu 24.04 LTS 虚拟机桌面中实际执行命令后截取；同目录的 `selftest.sh` 可在虚拟机里一键复测。
