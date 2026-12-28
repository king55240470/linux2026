# 服务器搭建（ssh / nginx / mysql / redis）

以下四个服务器均已在本机 Ubuntu 26.04.1 LTS 虚拟机（VMware，NAT 模式，IP 192.168.111.128）中实际安装并验证，服务均设置为开机自启。每个服务器单独一篇，命令与验证方式如下；实际验证记录见 [验证结果.md](验证结果.md)。

| 服务器 | 作用 | 默认端口 | 文档 |
|---|---|---|---|
| openssh-server | SSH 远程登录 | 22 | [01-openssh-server.md](01-openssh-server.md) |
| nginx | Web 静态页面服务器 | 80 | [02-nginx.md](02-nginx.md) |
| mysql-server | 关系数据库 | 3306 | [03-mysql.md](03-mysql.md) |
| redis-server | 内存键值数据库 | 6379 | [04-redis.md](04-redis.md) |

通用检查命令：

```bash
# 查看本机 IP 地址
ifconfig
# 或
ip addr show
```

虚拟机使用 NAT 时，Windows 往往无法直接访问虚拟机 IP，可在 VMware 的“虚拟网络编辑器”中为 VMnet8 配置端口转发（如主机 2222 → 虚拟机 22、主机 8080 → 虚拟机 80），或在虚拟机设置里改用桥接模式。
