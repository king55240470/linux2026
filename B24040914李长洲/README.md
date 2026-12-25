# Linux 课程作业提交

- **姓名**：李长洲
- **学号**：B24040914
- **GitHub**：Zh0uker
- **完成日期**：2026-12-25
- **实验环境**：VMware Workstation，Ubuntu 22.04.4 LTS（`zok-virtual-machine`，本次 IPv4 `192.168.159.128`）

## 一、作业与实验报告

| 内容 | 说明 |
| --- | --- |
| [第一次作业：Linux 环境准备与 Git 入门](B24040914李长洲的作业提交1/B24040914李长洲.md) | 安装并配置 VMware、Ubuntu、FinalShell、VS Code 与 Git，完成账号注册、Fork、克隆、提交和 Pull Request 流程 |
| [Linux课程服务器搭建实验报告.pdf](Linux课程服务器搭建实验报告.pdf) | **OpenSSH、Nginx、MySQL、Redis 四个服务器放在同一份 PDF**：安装配置、实测输出、Windows 主机跨机验证与总结，共 10 页 |
| [实验一_Linux基本命令实验报告.pdf](实验一_Linux基本命令实验报告.pdf) | 目录操作、文件操作、用户管理、权限管理、归档压缩、文本检索，共 9 页 |
| [实验二_Shell程序设计实验报告.pdf](实验二_Shell程序设计实验报告.pdf) | 变量作用域、引号与展开、分时段问候、整数比较、数组最小值、可执行普通文件计数、素数判断，共 10 页 |
| [实验三_C语言程序设计实验报告.pdf](实验三_C语言程序设计实验报告.pdf) | 标准 I/O 文本读取、目录遍历、改变进程工作目录；三个程序均含完整源码、Makefile、构建与实测，共 9 页 |

报告中的截图均来自本次在 Ubuntu 虚拟机上的实际操作。

## 二、源代码

### 实验二：Shell 程序设计

源代码位于 [exp2](exp2/)：

- [greeting.sh](exp2/greeting.sh)：按当前小时问候；可传 `00`–`23` 的小时参数测试边界。
- [compare.sh](exp2/compare.sh)：从标准输入读取两个整数，判断大于、小于或等于。
- [smallest.sh](exp2/smallest.sh)：使用数组与循环求最小值。
- [count_executable.sh](exp2/count_executable.sh)：统计当前目录下的可执行普通文件。
- [is_prime.sh](exp2/is_prime.sh)：用 Shell 函数和返回状态判断素数。

在 Linux 中可先执行 `chmod +x exp2/*.sh`，再按报告中的示例运行。

### 实验三：Linux 下的 C 语言程序设计

源代码位于 [exp3](exp3/)，三个程序各自有独立目录、`Makefile`、C 源文件及运行所需样例：

- [readfile](exp3/readfile/)：`fopen`、`fgetc`、`fputc` 等标准 I/O 逐字节显示文本文件。`make && ./readfile sample.txt`。
- [listdir](exp3/listdir/)：`scandir` + `alphasort` 输出当前目录中的文件名，包含隐藏项、排除 `.` 与 `..`。在该目录 `make` 后，执行 `(cd ../listdir_demo && ../listdir/listdir)` 可运行样例。
- [changedir](exp3/changedir/)：`getcwd` 与 `chdir` 显示当前进程切换前后的工作目录。`make && ./changedir demo_target`。

三个程序统一使用 `-std=c11 -Wall -Wextra -Wpedantic -O2` 编译，均无警告；每个目录均可执行 `make clean` 清理构建产物。仓库只提交源代码、样例与说明，不提交编译生成的 `.o` 或可执行文件。

## 三、实测记录

[evidence](evidence/) 保存原始输出与终端截图；报告中的图片按对应实验节选这些记录。

- [server_verify_guest.txt](evidence/server_verify_guest.txt)：虚拟机内服务版本、systemd 状态、监听端口、MySQL 权限与 Redis 认证等最终复核。
- [server_verify_host.txt](evidence/server_verify_host.txt)：从 Windows 主机跨机检查 SSH/Nginx/Redis 的实测记录。
- [exp1_user_creation.txt](evidence/exp1_user_creation.txt)：实验一创建用户、设置主组及文件归属的原始输出。
- [exp2_tests.txt](evidence/exp2_tests.txt)：五个 Shell 脚本的正常、边界、非法输入回归测试。
- [exp3_tests.txt](evidence/exp3_tests.txt)：三个 C 程序的编译、正常功能、错误路径、清理和回归测试。
- [screenshots](evidence/screenshots/)：服务器与三个实验的最终终端截图。

## 四、说明

- 服务器报告按照老师要求将四个服务器的任务合并在 **同一个 PDF** 中；四个 systemd 服务均已设置为开机启动。
- MySQL 按课程基础要求仅在本机回环地址提供数据库服务，使用新建的 `myuser` 账号经 TCP 验证登录、授权和读写；Windows 无法直连 3306 属于该配置下的预期现象。
- Redis 的连接与认证使用 `redis-cli` 和 Windows 端 TCP/RESP 实测，未使用课件中的第三方图形客户端 RedisInsight。
- 课程讲义指定的 `111111` 与 `123456` 仅用于这台隔离教学虚拟机的练习；实际环境应改用强口令。
