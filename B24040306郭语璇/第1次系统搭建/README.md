# 第 1 次系统搭建：openssh-server

## 环境
- Ubuntu 26.04 LTS（WSL2），主机名 DESKTOP-8CIAKMH
- 安装前用 `apt-get install -s` 确认依赖可解析

## 步骤

1. 安装

   ```bash
   sudo apt-get install -y openssh-server
   ```

2. 启动并设为开机自启

   ```bash
   sudo systemctl enable --now ssh
   systemctl status ssh --no-pager
   ```

   注意：26.04 默认由 `ssh.socket` 做套接字激活，装完不执行 `enable --now` 时
   `systemctl status ssh` 显示的是 `inactive (dead)`，但 22 端口其实已经在监听，
   连上来才会拉起服务。执行 enable 之后 `ssh.service` 才是常驻的 running。

3. 查看 IP 与端口

   ```bash
   ip -4 addr show eth0 | grep inet
   ss -tln | grep :22
   ```

4. 远程登录后执行命令（相当于用 PuTTY / Xshell 连上虚拟机）

   ```bash
   ssh localhost
   pwd
   ls
   mkdir njupt
   cd njupt
   touch hello.txt
   ls
   echo "I love njupt" > hello.txt
   cat hello.txt
   ```

## 截图

| 文件 | 内容 |
|---|---|
| 图1-1_安装openssh-server.png | apt 安装过程，生成 RSA/ECDSA/ED25519 三种主机密钥 |
| 图1-2_服务状态与监听端口.png | 服务 running、eth0 地址 172.31.193.149、22 端口监听 |
| 图1-3_远程登录与命令操作.png | ssh 登录成功后的操作序列，hello.txt 内容为 I love njupt |

## 说明
本机用 `ssh localhost` 验证登录流程，效果与从物理机连虚拟机一致；
若要从 Windows 侧连接，直接在 PowerShell 里 `ssh 用户名@172.31.193.149` 即可。

## 补充：开机自启
安装时执行 `systemctl enable --now ssh` 只是为了让服务当场跑起来、方便截图，
实验做完后已执行 `sudo systemctl disable ssh ssh.socket` 取消自启，恢复成
26.04 默认的套接字激活方式。以后需要远程连接时，先 `sudo systemctl start ssh`
再连即可，平时不必让它常驻。
