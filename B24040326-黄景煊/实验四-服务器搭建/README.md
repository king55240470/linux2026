# 实验四 常用服务器搭建

> 学号：B24040326　姓名：黄景煊
>
> 搭建组合：**SSH 服务器 + Nginx Web 服务器 + vsftpd FTP 服务器**（共 3 种）

## 一、实验环境

| 项目 | 配置 |
|------|------|
| 操作系统 | Ubuntu 26.04 LTS |
| 虚拟化平台 | VMware Workstation（NAT 网络） |
| 网卡 | ens33，IPv4 地址 `192.168.237.129/24` |
| NAT 网关 | `192.168.237.1` |
| 登录用户 | 普通用户 `baium`（UID 1000），管理账户 `root` |
| 防火墙 | ufw 默认不活动，未拦截端口 |

查看网络地址的命令：

```bash
ip -4 addr show ens33
```

## 二、搭建过程

### 1. SSH 服务器（openssh-server）

SSH 用于远程登录管理主机，安装服务端软件包：

```bash
apt-get update
apt-get install -y openssh-server
```

修改 `/etc/ssh/sshd_config`，确认允许密码认证：

```bash
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config
```

启动服务并设置开机自启：

```bash
systemctl enable ssh
systemctl restart ssh
```

实测版本与监听情况：

```bash
$ sshd -V
OpenSSH_10.2p1 Ubuntu-2ubuntu3.8, OpenSSL 3.5.5 27 Jan 2026

$ ss -tlnp | grep :22
LISTEN 0 4096 0.0.0.0:22 0.0.0.0:* users:(("sshd",pid=3703,fd=3))
```

### 2. Nginx Web 服务器

安装 Nginx：

```bash
apt-get install -y nginx
systemctl enable nginx
systemctl restart nginx
```

替换默认站点首页，放入自定义测试页面（完整文件见 `configs/index.html`）：

```bash
cp configs/index.html /var/www/html/index.html
chmod 644 /var/www/html/index.html
systemctl reload nginx
```

实测版本与监听情况：

```bash
$ nginx -v
nginx version: nginx/1.28.3 (Ubuntu)

$ ss -tlnp | grep :80
LISTEN 0 511 0.0.0.0:80 0.0.0.0:* users:(("nginx",pid=5171,fd=5))
```

### 3. vsftpd FTP 服务器

安装 vsftpd，并备份原始配置：

```bash
apt-get install -y vsftpd
cp /etc/vsftpd.conf /etc/vsftpd.conf.orig
```

编辑 `/etc/vsftpd.conf`（完整配置见 `configs/vsftpd.conf`），关键项说明：

| 配置项 | 取值 | 作用 |
|--------|------|------|
| `listen` | YES | 监听 IPv4 |
| `anonymous_enable` | NO | 禁止匿名登录 |
| `local_enable` | YES | 允许系统本地用户登录 |
| `write_enable` | YES | 允许上传、写入 |
| `chroot_local_user` | YES | 把用户限制在自己的主目录内 |
| `allow_writeable_chroot` | YES | 允许可写的 chroot 目录 |
| `pasv_min_port / pasv_max_port` | 40000 / 40100 | 固定被动模式端口范围，便于 NAT 穿透 |

重启并设置开机自启：

```bash
systemctl enable vsftpd
systemctl restart vsftpd
```

实测监听情况：

```bash
$ ss -tlnp | grep :21
LISTEN 0 32 0.0.0.0:21 0.0.0.0:* users:(("vsftpd",pid=6202,fd=3))
```

## 三、验证结果

### 1. 三个服务的运行与自启状态

```bash
$ for s in ssh nginx vsftpd; do
    printf '%-8s active=%-8s enabled=%s\n' $s $(systemctl is-active $s) $(systemctl is-enabled $s)
  done
ssh      active=active   enabled=enabled
nginx    active=active   enabled=enabled
vsftpd   active=active   enabled=enabled
```

### 2. 端口监听汇总

```bash
$ ss -tlnp | grep -E ':22|:80|:21'
LISTEN 0 511  0.0.0.0:80  0.0.0.0:*  nginx
LISTEN 0 32   0.0.0.0:21  0.0.0.0:*  vsftpd
LISTEN 0 4096 0.0.0.0:22  0.0.0.0:*  sshd
```

### 3. 功能验证

- **SSH 远程登录**：在主机上执行 `ssh root@192.168.237.129`，输入密码后成功进入 shell。
- **HTTP 访问**：浏览器或 `curl http://192.168.237.129/` 返回 `200`，正确显示自定义测试页面。

```bash
$ curl -s -o /dev/null -w "%{http_code}\n" http://192.168.237.129/
200
```

- **FTP 上传下载**：使用本地用户 `baium` 登录 FTP，登录后根目录被 chroot 到其主目录（`PWD` 显示为 `/`）；测试文件上传、再下载，内容完全一致，且无法通过 `cd ..` 跳出主目录。

## 四、文件清单

```text
实验四-服务器搭建/
├── README.md                # 本报告
├── provision_servers.sh     # 三种服务器一键搭建脚本
└── configs/
    ├── index.html           # Nginx 自定义测试首页
    ├── vsftpd.conf          # vsftpd 完整配置
    ├── bootstrap.sh         # 开机引导脚本（用于先打通 SSH）
    └── bootstrap.service    # 引导脚本对应的 systemd 单元
```

## 五、一键复现

在能正常使用终端的 Ubuntu 环境中，以 root 身份执行：

```bash
cd 实验四-服务器搭建
bash provision_servers.sh
```

脚本会依次完成三种服务器的安装、配置、启动与开机自启，并在最后打印 22 / 80 / 21 端口的监听结果。
