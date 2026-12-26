# 四项服务实验与本机自检

从 macOS 连接 Ubuntu 虚拟机时，我先在虚拟机内检查服务，再换到主机测试。两个位置的结果有时不同。Nginx 的首页和 Redis 的图形连接都遇到过这种情况。

| 记录 | 当时的验证 | 复查时容易漏掉的地方 |
|---|---|---|
| [OpenSSH](OpenSSH/README.md) · [PDF](OpenSSH/report.pdf) | 密码、公钥登录与远端文件操作 | 客户端发起连接，登录后命令由远端 Shell 执行 |
| [Nginx](Nginx/README.md) · [PDF](Nginx/report.pdf) | 主机与虚拟机均读到自定义首页 | 终端能访问时，仍需单独检查浏览器的局域网权限 |
| [MySQL 与 grep](MySQL/README.md) · [PDF](MySQL/report.pdf) | 本地套接字、TCP、DBeaver 连接及四条正则 | ARM64 虚拟机无法直接运行误装的 x86-64 客户端 |
| [Redis](Redis/README.md) · [PDF](Redis/report.pdf) | 匿名拒绝、认证读写、SSH 转发 | 图形客户端最终通过本地端口转发连接，直连失败的具体原因仍待确认 |

## 自检范围

在安装了相应服务的 Ubuntu 24.04 实验虚拟机中，进入本目录运行 [selftest.sh](selftest.sh)。使用 Bash、systemd、timeout、Python 3 和 curl，无需管理员权限。一次检查通常会留下本机连接日志，也可能触发 SSH 套接字按需启动。

```bash
bash selftest.sh          # 依次检查四项
bash selftest.sh nginx    # 也可单选 ssh、nginx、mysql、redis
```

| 参数 | 除服务状态外的通过条件 | 仍需人工验证 |
|---|---|---|
| ssh | 本机 22 端口发来 SSH 2.0 标识行 | 远端公钥登录 |
| nginx | 本机首页返回 200 且正文含 `hello, njupt` | 主机浏览器访问 |
| mysql | 本地默认套接字返回 MySQL 协议 10 握手包头 | 账号授权与 SQL 查询 |
| redis | 未认证 PING 收到 NOAUTH | 认证后能否读写指定键 |

退出码 0 表示所选检查全部通过，1 表示至少一项未达预期，2 表示参数用错。默认端口、套接字、页面和认证策略均取自课堂环境。服务端配置不同也会触发失败。

脚本是整理时补写的工具。以上历史结果来自各篇的实验记录。可运行 `python3 test_selftest.py` 用模拟响应验证脚本分支，测试不连接服务。
