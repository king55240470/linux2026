# 第一次 Linux 课程任务完成情况清单

姓名：张证凯　　学号：B24040313

## 课程环境

- [x] 已安装 VirtualBox，并创建 Ubuntu 24.04 虚拟机。
- [x] 已安装 Xshell，并使用 SSH 登录 Linux 虚拟机，完成基本命令操作。[SSH 登录截图](作业1--搭建第一个服务器/a085eaaec6f39c84d55d1d317fe1499d.png)
- [x] 已安装 OpenSSH Server，并确认 SSH 连接可用。[安装截图](作业1--搭建第一个服务器/0f337d3d7ff8731e4228fdefcd7b4ebc.png)
- [x] 已安装 Visual Studio Code 和 Markdown Preview Enhanced 扩展。
- [x] 已安装 Git for Windows（含 Git Bash），并建立课程作业的本地 Git 仓库。
- [x] 已使用 Markdown 编写本次课程任务完成情况清单。

## 后续课程实验与服务器任务

| 内容 | 完成情况 | 实验材料 |
| --- | --- | --- |
| 实验一：Linux 基本命令 | 已完成 | [实验1](实验1/) |
| 实验二：Shell 程序设计 | 已完成 | [实验2](实验2/) |
| 实验三：C 程序设计 | 已完成 | [实验3](实验3/) |
| 服务器一：OpenSSH | 已完成 | [作业1](作业1--搭建第一个服务器/) |
| 服务器二：Nginx | 已完成 | [作业2](作业2--第二个服务器/) |
| 服务器三：MySQL | 已完成 | [作业3](作业3--第三个服务器/) |

本地实验及作业材料已整理。期末提交按照老师的 GitHub 作业提交流程办理。

## 源代码运行方式

### 实验二 Shell 程序设计

源码位于 [实验2/源代码](实验2/源代码/)。在 Ubuntu 终端进入该目录后运行：

```bash
bash greeting.sh
printf "%s\n" 9 3 | bash compare.sh
bash minimum.sh
bash prime.sh 7
bash prime.sh 8
(cd exec_test && chmod +x run1.sh run2.sh && chmod -x readme.txt && mkdir -p subdir && bash ../count_exec.sh)
```

局部变量、环境变量及引号的交互命令见实验二前两张截图；引号实验的测试文件位于 `quotes`。

### 实验三 C 程序设计

源码位于 [实验3/源代码](实验3/源代码/)，在 Ubuntu 中进入该目录后分别执行：

```bash
(cd 01-showfile && make && ./showfile sample.txt && make clean)
(cd 02-listdir && mkdir -p subdir && make && ./listdir && make clean)
(cd 03-changedir && mkdir -p testdir && make && ./changedir testdir && make clean)
```

每个 Makefile 独立编译源文件、生成目标文件和可执行文件，并通过 `make clean` 清理目标文件。
