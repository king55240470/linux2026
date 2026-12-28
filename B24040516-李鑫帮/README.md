# Linux 课程作业 — B24040516 李鑫帮

- 姓名：李鑫帮
- 学号：B24040516
- 课程仓库：https://github.com/king55240470/linux2026
- 个人 fork：https://github.com/lixinbang/linux2026

## 目录

| 目录 | 内容 |
|---|---|
| [实验一-Linux基础](实验一-Linux基础/) | Linux 目录/文件操作、用户管理、权限管理、tar 打包、grep 正则 |
| [实验二-shell程序设计](实验二-shell程序设计/) | 5 个 shell 脚本（问候语、比较大小、最小值、可执行文件计数、素数判断） |
| [实验三-C程序设计](实验三-C程序设计/) | 3 个 C 程序与 Makefile（查看文件、列目录、切换目录） |
| [服务器搭建](服务器搭建/) | openssh-server、nginx、mysql、redis 四种服务器搭建步骤 |

## 第一次 Linux 课程任务完成清单

- [x] 安装虚拟机工具 VMware Workstation，创建 Ubuntu 虚拟机（本机实际为 Ubuntu 26.04.1 LTS）
- [x] 安装 PuTTY / Xshell 等终端连接工具
- [x] 确认 openssh-server 已运行，并用 PuTTY 成功连接虚拟机
- [x] 在 Windows 上安装 VS Code，并安装 Markdown Preview Enhanced 插件
- [x] 在 VS Code 中用 Markdown 编写这份首次作业完成情况清单
- [x] 将课程仓库 fork 到自己的 GitHub 账号，并克隆到本地
- [x] 在仓库中新建 `B24040516-李鑫帮` 目录，提交作业文件
- [x] 通过 Pull Request 向老师的仓库申请合并

## 环境信息

- 本机：Windows 11，VS Code + Markdown Preview Enhanced，Git for Windows
- 虚拟机：VMware Workstation，Ubuntu 26.04.1 LTS，NAT 网络
- 虚拟机 IP：`192.168.111.128`，登录用户 `lixinbang`
- 连接方式：`ssh lixinbang@192.168.111.128`
- 实验命令与脚本验证环境：Ubuntu 22.04（GCC 11.4、bash 5.1），与课程虚拟机命令完全兼容
- 服务器搭建状态：openssh-server、nginx、mysql-server、redis-server 均已在本机 Ubuntu 虚拟机中安装、开机自启并从 Windows 验证通过（见 [服务器搭建/验证结果.md](服务器搭建/验证结果.md)）

## 关于使用智能体的思考

- **使用前**：先明确要做的事——环境清单、三份实验的报告与代码、四个服务器的搭建步骤，并要求产出可复现的命令和文件，而不是只给一段说明。
- **完成得怎么样**：智能体生成了 Markdown 清单、脚本与 C 程序、Makefile 和报告草稿；命令都在 Ubuntu 环境中实际运行验证过（见各实验的 `output.txt`）。服务器搭建部分也已在本机 Ubuntu 虚拟机中实际完成，四个服务均可从 Windows 访问。
- **拓展能力边界**：它帮助快速整理了排错思路（例如 shell 中 `$FIRST` 大小写、`hour =` 不能有空格、Makefile 的 `.o` 规则）和文档结构；这些细节是自己查手册也能学会、但需要更长时间的。
- **还可以怎么用**：后续可以让它检查脚本的边界输入（如素数判断的 0/1/负数）、批量生成测试数据，或者把实验报告转换为 PDF。
