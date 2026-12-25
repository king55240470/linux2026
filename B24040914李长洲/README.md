# 实验一：Linux 基本命令与系统管理

- **姓名**：李长洲
- **学号**：B24040914
- **GitHub**：Zh0uker
- **实验环境**：VMware Workstation，Ubuntu 22.04.4 LTS（`zok-virtual-machine`，账号 `zok`）
- **完成日期**：2026-12-25

## 实验报告

[实验一_Linux基本命令实验报告.pdf](实验一_Linux基本命令实验报告.pdf)（9 页）

报告包含实验目的与环境、各任务的操作命令、实测输出分析和总结，主要内容：

1. 目录操作：`pwd`、`cd`、`mkdir`、`ls`、`rmdir`。
2. 文件操作：`touch`、输出重定向、`cat`、`cp`、`mv`。
3. 用户管理：创建 `student` 组和 `NY0914` 用户，设置主组并检查文件归属。
4. 权限管理：`chmod` 数字/符号模式及 SUID、SGID、Sticky 特殊权限。
5. 归档压缩：`tar -czvf` 打包，`tar -xzvf` 解包。
6. 文本检索：`grep` 的行首、行尾、转义点号和字符集合匹配。

## 实测截图

以下均为本次 Ubuntu 虚拟机中的真实终端截图：

- [目录操作](evidence/screenshots/05_exp1_directory.png)
- [文件操作](evidence/screenshots/06_exp1_files_final.png)
- [用户管理](evidence/screenshots/07_exp1_user.png)
- [文件权限的九种状态](evidence/screenshots/08_exp1_permissions_final.png)
- [归档压缩与解包](evidence/screenshots/09_exp1_tar_final.png)
- [文本检索](evidence/screenshots/10_exp1_grep_final.png)

## 原始记录

- [exp1_user_creation.txt](evidence/exp1_user_creation.txt)：创建 `NY0914`、设置主组为 `student` 以及验证用户和文件归属的原始输出。

本次提交仅包含实验一的报告、截图与记录。
