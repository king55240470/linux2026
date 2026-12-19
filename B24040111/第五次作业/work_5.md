# 这是我的第五次作业
---
这次的作业是搭建一个 redis 服务器（由于自己的设备是 arch，可能与老师给的教程有所出入）：
1. 安装 redis
2. 修改配置，允许远程连接并设置密码
3. 启动并查看状态
4. 确认服务已经在监听
---
具体代码为：

```bash
# 官方源没有 redis 软件包，下载源码编译，装到用户目录
curl -fL -o /tmp/redis-stable.tar.gz https://download.redis.io/redis-stable.tar.gz
tar -xzf /tmp/redis-stable.tar.gz -C /tmp
cd /tmp/redis-stable
make -j"$(nproc)"
install -m 755 src/redis-server src/redis-cli "$HOME/.local/bin/"

mkdir -p "$HOME/.local/etc/redis" "$HOME/.local/var/lib/redis" \
  "$HOME/.local/var/log/redis" "$HOME/.local/var/run"
cp redis.conf "$HOME/.local/etc/redis/redis.conf"
```

配置文件 `~/.local/etc/redis/redis.conf` 里，按要求改两处：

```
bind 0.0.0.0
requirepass 123456
```

Arch 上用用户级 systemd 启动，对应老师步骤里的 `systemctl restart redis-server`。单元文件放在 `~/.config/systemd/user/redis-server.service`，`ExecStart` 指向上面的配置文件。

```bash
systemctl --user daemon-reload
systemctl --user enable --now redis-server
systemctl --user status redis-server

redis-cli -a 123456 PING
```

`PING` 返回 `PONG`。不带密码连接时返回 `NOAUTH Authentication required.`

---
效果图为：

服务处于运行状态，监听 `0.0.0.0:6379`。

![alt text](./pic_1.png)

6379 端口已被该服务占用，再前台启动一次会失败，说明服务器已经在听这个端口。

![alt text](./pic_2.png)
