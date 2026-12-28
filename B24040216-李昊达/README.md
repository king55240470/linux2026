# B24040216-李昊达

Linux 操作系统课程（linux2026）个人作业目录。

- 姓名：李昊达
- 学号：B24040216
- 环境：Windows 11 + VMware Workstation 17 + Ubuntu 24.04 LTS（主机名 ubuntu，用户 lhd）

## 目录一览

| 目录 / 文件 | 内容 |
| --- | --- |
| [实验1](实验1/实验1.md) | 目录与文件操作、用户管理、权限管理、tar 归档与 grep 检索；`scripts/` 下为可运行的演示脚本 |
| [实验2](实验2/实验2%20Shell%20程序设计.md) | Shell 变量、引号与通配符、时间问候、整数比较、最小值、可执行文件统计、素数判断等脚本 |
| [实验3](实验3/实验3%20C%20程序设计.md) | 标准 I/O 文件读取、目录遍历、进程工作目录切换三个 C 程序及 Makefile 工程 |
| [第一次课程作业](第一次课程作业.md) | 虚拟机、Ubuntu、OpenSSH、PuTTY、VS Code 与 GitHub 提交环境的搭建清单 |
| [mysql](mysql/mysql服务器.md) | MySQL 8.0 安装、建库建用户、远程访问与登录验证（附 `selftest.sh`） |
| [nginx](nginx/web服务器nginx.md) | Nginx 安装、个人主页部署、8080 虚拟主机、访问控制与 gzip 压缩 |
| [openssh](openssh/openssh服务器.md) | OpenSSH 服务检查、PuTTY/命令行登录、密钥登录与 sshd 安全加固 |
| [redis](redis/redis服务器.md) | Redis 安装、密码认证、键值读写、远程连接与 RedisInsight 连接参数 |
| [服务器搭建报告.pdf](服务器搭建报告.pdf) | MySQL / Nginx / OpenSSH / Redis 四个模块的汇总报告（23 页，含封面、目录、截图与验证输出） |

## 运行方式

- 实验一、实验二的脚本（`scripts/`）建议在 Ubuntu 或 Git Bash 中执行 `bash run_all.sh`。
- 实验三的三个子目录均带有 `Makefile`，进入目录后执行 `make` 编译，`make cleanobj` 只清理 `.o`，`make clean` 同时清理可执行文件。
- `mysql` / `nginx` / `openssh` / `redis` 四个目录中的 `selftest.sh` 需在 Ubuntu 虚拟机中运行（需要已按对应文档完成服务安装与配置）。
- 四个服务器模块另有一份合并排版的 PDF 报告：[`服务器搭建报告.pdf`](服务器搭建报告.pdf)，内容与四份 Markdown 文档一致，按 MySQL → Nginx → OpenSSH → Redis 顺序编排。

## 说明

各目录中的 `images/` 为运行截图：`mysql`、`nginx`、`openssh`、`redis` 四个目录的截图是在 Ubuntu 24.04 LTS 虚拟机桌面里实际执行文档中的命令后截取的（主机 192.168.30.128）；`实验1`、`实验2`、`实验3` 的终端图为按实验报告中的命令与输出整理的演示截图。
