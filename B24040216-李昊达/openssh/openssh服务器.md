# OpenSSH 服务器配置与远程连接

> 姓名：李昊达　学号：B24040216　环境：Ubuntu 24.04 LTS（主机名 ubuntu，用户 lhd，IP 192.168.30.128）/ OpenSSH_9.6p1 Ubuntu-3ubuntu13.20 / Windows 11 主机

## 一、任务目标

确认 Ubuntu 虚拟机的 OpenSSH 服务已开启并监听 22 端口，练习从 Windows 主机通过命令行 `ssh` 与图形工具连接虚拟机；配置 ed25519 密钥免密登录，并对 `sshd` 做基本安全加固。

## 二、服务状态与地址确认

```bash
systemctl is-active ssh
ssh -V
sudo ss -tlnp | grep ':22 ' | grep sshd
ip -4 -o addr show scope global | awk '{print $2, $4}'
```

实际结果（图 1）：

- `systemctl is-active ssh` 返回 `active`；
- `ssh -V` 输出 `OpenSSH_9.6p1 Ubuntu-3ubuntu13.20, OpenSSL 3.0.13 30 Jan 2024`；
- `ss` 显示 `sshd` 同时监听 `0.0.0.0:22` 与 `[::]:22`；
- 网卡 `ens33` 的地址为 `192.168.30.128/24`（VMware NAT 网段 192.168.30.0/24）。

## 三、从 Windows 主机连接

命令行方式（Windows 11 自带 OpenSSH 客户端，或 Git Bash）：

```powershell
PS> ssh lhd@192.168.30.128
The authenticity of host '192.168.30.128' can't be established.
ED25519 key fingerprint is SHA256:....
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
lhd@192.168.30.128's password:
```

首次连接输入 `yes` 记录主机指纹，再输入 `lhd` 的密码即可进入 Ubuntu 终端。

PuTTY 方式：Session → Host Name 填 `lhd@192.168.30.128`，Port 填 `22`，Connection type 选 `SSH`，点击 Open 后在弹窗确认主机指纹并输入密码。

## 四、配置密钥登录

在虚拟机里生成 ed25519 密钥对并把公钥加入授权列表：

```bash
ssh-keygen -t ed25519 -C "lihaoda@B24040216" -f ~/.ssh/id_ed25519
ssh-copy-id lhd@192.168.30.128
```

检查密钥、指纹与权限：

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
ls -ld ~/.ssh ~/.ssh/authorized_keys
```

实际输出（图 2）：

- 指纹行：`256 SHA256:Lhq7koaqBQYCeIwae0ZPgC/1D/uodrD7hnrpPV9iEB0 lihaoda@B24040216 (ED25519)`；
- 权限：`.ssh` 为 `drwx------`（700），`authorized_keys` 为 `-rw-------`（600）；
- 免密登录验证：

```bash
ssh lhd@192.168.30.128 "hostname; whoami; echo 姓名：李昊达 学号：B24040216"
```

返回 `ubuntu`、`lhd`、`姓名：李昊达 学号：B24040216`，全程未提示输入密码。

## 五、sshd 安全加固

新建独立配置文件 `/etc/ssh/sshd_config.d/99-lihaoda.conf`（`sshd_config` 默认会包含该目录下的 `*.conf`）：

```text
PermitRootLogin no
PasswordAuthentication yes
PubkeyAuthentication yes
MaxAuthTries 3
ClientAliveInterval 120
AllowUsers lhd
```

保存后先做语法检查，再重启服务并查看生效值：

```bash
sudo sshd -t && echo 'sshd config syntax ok'
sudo systemctl restart ssh
sudo sshd -T | grep -E '^(permitrootlogin|passwordauth|pubkeyauth|maxauthtries|allowusers)'
```

生效配置输出（图 3）：

```text
maxauthtries 3
permitrootlogin no
pubkeyauthentication yes
passwordauthentication yes
allowusers lhd
pubkeyauthoptions none
```

验证加固效果：

```bash
ssh -o BatchMode=yes root@192.168.30.128 true
ssh -o BatchMode=yes lhd@192.168.30.128 whoami
```

- root 登录返回 `root@192.168.30.128: Permission denied (publickey,password).`，说明 `PermitRootLogin no` 生效；
- `lhd` 用密钥登录返回 `lhd`，说明普通用户不受影响。

## 六、常见问题排查

| 现象 | 排查命令 | 处理 |
| --- | --- | --- |
| 连接被拒绝 | `systemctl is-active ssh` | 安装并启动 `openssh-server` |
| 出现 `Host key verification failed` | `ssh-keyscan -H 192.168.30.128 >> ~/.ssh/known_hosts` | 首次连接前导入主机公钥 |
| 密钥登录仍要求密码 | `ls -ld ~/.ssh ~/.ssh/authorized_keys` | 把 `.ssh` 改为 700、`authorized_keys` 改为 600 |
| 改坏配置后服务起不来 | `sudo sshd -t` | 按提示修正或删除 `99-lihaoda.conf` |

## 七、运行截图

![服务状态与端口监听](images/01-服务状态与端口监听.png)

![ssh登录与密钥配置](images/02-ssh登录与密钥配置.png)

![安全加固与验证](images/03-安全加固与验证.png)

> 以上截图均在 Ubuntu 24.04 LTS 虚拟机桌面中实际执行命令后截取；同目录的 `selftest.sh` 可在虚拟机里一键复测。
