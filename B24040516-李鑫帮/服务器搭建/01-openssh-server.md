# 1. openssh-server（SSH 服务器）

目标：搭建 SSH 服务器，允许从 Windows 远程访问 Ubuntu 虚拟机。

## 步骤

```bash
# 1. 安装 openssh-server（通常 Ubuntu 桌面版已安装）
sudo apt install openssh-server -y

# 2. 查看虚拟机 IP 地址
ifconfig
# 记下 eth0 / ens33 的 inet 地址，例如 192.168.111.128

# 3. 确认 ssh 服务正在运行
systemctl status ssh

# 4. 在 Windows 上打开 PuTTY / Xshell / 终端，连接：
#    Host Name: 192.168.111.128    Port: 22
#    （或 ssh lixinbang@192.168.111.128）
```

## 验证

- 使用 PuTTY 或 `ssh` 输入用户名 `lixinbang` 和密码，登录后出现 `lixinbang@lixinbang-VMware-Virtual-Platform:~$` 提示符；
- 登录后依次执行：

```bash
pwd                 # /home/lixinbang
ls                  # 列出当前目录
mkdir njupt         # 创建 njupt 目录
cd njupt            # 进入目录
touch hello.txt     # 创建空文件
ls                  # 看到 hello.txt
echo "I love njupt" > hello.txt
cat hello.txt       # 输出 I love njupt
```

- 在 Windows 上可以用 `scp` 传输文件，验证双向访问：

```bash
scp hello.txt lixinbang@192.168.111.128:~/
```

## 说明

- `ssh` 服务默认监听 22 端口；若启用了 ufw，需要 `sudo ufw allow 22`。
- VMware NAT 模式下如果 Windows 无法连接，检查虚拟机是否确实拿到了 IP，并可在虚拟网络编辑器中添加端口转发。
