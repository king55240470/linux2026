# 4. redis-server（Redis 服务器）

目标：安装 Redis，修改配置以允许远程连接并设置密码，用 RedisInsight 验证连接。

## 步骤

```bash
# 1. 安装 redis-server
sudo apt install redis-server -y

# 2. 修改配置
sudo vim /etc/redis/redis.conf
# 找到 bind 127.0.0.1，改为：bind 0.0.0.0（允许远程连接）
# 找到 # requirepass，去掉 # 并设置密码：requirepass 123456

# 3. 重启服务
sudo systemctl restart redis-server

# 4. 在 Windows 下载 RedisInsight（Redis 官网）
# 5. Connection settings：Host 填虚拟机 IP，Port 6379，Password 123456，
#    注意删除用户名 default
# 6. 连接成功
```

## 验证

```bash
redis-cli -h 127.0.0.1 -p 6379 -a 123456
127.0.0.1:6379> ping
PONG
127.0.0.1:6379> set name njupt
OK
127.0.0.1:6379> get name
"njupt"
```

- `systemctl status redis-server` 应为 active (running)；
- RedisInsight 连接后能执行 set/get 等命令；
- 如从 Windows 访问，需开放 6379 端口：`sudo ufw allow 6379`；同时注意 `bind 0.0.0.0` 和强密码的安全性，实验环境中使用 `123456`，实际生产应使用更复杂密码。
- 本机实际配置：Redis 8.0.5，`bind 0.0.0.0`、`protected-mode no`、`requirepass 123456`；从 Windows 使用 redis-py 连接 6379 端口，`PING` 返回 True，`GET oslab` 返回 `njupt`。

## 说明

- 修改配置文件后必须重启 `redis-server` 才生效。
- RedisInsight 连接时如果保留默认用户名 `default` 而 Redis 6+ 使用 ACL，可能认证失败；按课件提示删除用户名再连接。
