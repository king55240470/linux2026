# 第 4 次系统搭建：redis 服务器

## 步骤

1. 安装

   ```bash
   sudo apt-get install -y redis-server
   ```

2. 修改配置，允许远程连接并设置密码

   ```bash
   sudo su root
   cd /etc/redis
   sed -i 's/^bind 127.0.0.1 -::1/bind 0.0.0.0/' redis.conf
   sed -i 's/^# requirepass foobared/requirepass 123456/' redis.conf
   grep -E '^(bind|requirepass)' redis.conf
   ```

   两处改动：
   - `bind 127.0.0.1 -::1` → `bind 0.0.0.0`，监听所有网卡，才能被远程访问
   - `# requirepass foobared` → `requirepass 123456`，去掉注释并设置密码

   `/etc/redis` 目录权限是 750 root:redis，普通用户 `cd` 会 Permission denied，
   所以先切到 root 再操作。

3. 重启并查看状态

   ```bash
   sudo systemctl restart redis-server
   systemctl status redis-server --no-pager
   ```

   状态里 `└─1904 "/usr/bin/redis-server 0.0.0.0:6379"` 说明 bind 已经生效。

4. 客户端连接验证

   ```bash
   redis-cli -a 123456
   ping
   set name njupt
   get name
   keys *
   ```

   再用 eth0 的 IP 连一次，验证远程访问：
   ```bash
   redis-cli -h 172.31.193.149 -a 123456 ping
   ```

## 截图

| 文件 | 内容 |
|---|---|
| 图4-1_安装redis-server.png | apt 安装过程 |
| 图4-2_修改配置并重启.png | 两处配置修改、grep 结果、服务 running 且监听 0.0.0.0:6379 |
| 图4-3_客户端读写验证.png | PONG、set/get、keys，以及用 IP 远程连接返回 PONG |

## 说明
PPT 第 5、6 步用 RedisInsight 图形客户端连接。本机是 WSL 无桌面环境，改用
`redis-cli` 完成同样的连接与读写验证；`redis-cli -a` 会提示密码写在命令行不安全，
这是客户端的例行警告，不影响连接。

## 补充：开机自启
实验时用 `systemctl enable --now redis-server` 启动服务，实验完成后已执行
`sudo systemctl disable redis-server` 取消自启。需要用的时候
`sudo systemctl start redis-server` 起，`sudo systemctl stop redis-server` 停。
