# 实验三：Linux 下的 C 语言程序设计

- **姓名**：李长洲
- **学号**：B24040914
- **GitHub**：Zh0uker
- **实验环境**：VMware Workstation，Ubuntu 22.04.4 LTS（`zok-virtual-machine`，账号 `zok`）
- **完成日期**：2026-12-25

## 实验报告

[实验三_C语言程序设计实验报告.pdf](实验三_C语言程序设计实验报告.pdf)（9 页）

报告包括三个程序的设计思路、关键接口、完整源代码、Makefile、构建与实测分析。三个程序均以 `-std=c11 -Wall -Wextra -Wpedantic -O2` 编译且无警告。

## 源代码、样例与构建

三个程序各自有独立目录、C 源文件、`Makefile` 及运行所需样例，源码位于 [exp3](exp3/)：

| 程序 | 核心接口 | 构建与运行 |
| --- | --- | --- |
| [readfile](exp3/readfile/) | `fopen`、`fgetc`、`fputc`、`ferror`、`fclose` | `make && ./readfile sample.txt` |
| [listdir](exp3/listdir/) | `scandir`、`alphasort`、`strcmp`、`free` | `make` 后执行 `(cd ../listdir_demo && ../listdir/listdir)` |
| [changedir](exp3/changedir/) | `getcwd`、`chdir` | `make && ./changedir demo_target` |

- [readfile 样例](exp3/readfile/sample.txt) 包含普通文本、中文、空行及不同长度内容，用于核对逐字节原样输出。
- [listdir_demo](exp3/listdir_demo/) 含普通文件、子目录及隐藏文件，用于核对排序、隐藏项保留及 `.`、`..` 排除。
- [changedir 的目标目录](exp3/changedir/demo_target/) 用于验证 `chdir` 后进程的当前工作目录发生变化，而父 shell 的目录不变。

每个程序目录均可用 `make clean` 删除生成的 `.o` 和可执行文件；仓库只保留源码、样例和构建文件。

## 实测记录

- [exp3_tests.txt](evidence/exp3_tests.txt)：三个程序的编译、正常功能、输出字节比较、错误路径、清理及回归测试。
- [readfile 构建与运行](evidence/screenshots/18_exp3_readfile_final.png)
- [listdir 构建与运行](evidence/screenshots/19_exp3_listdir_final.png)
- [changedir 构建与运行](evidence/screenshots/20_exp3_changedir_final.png)

本次提交仅包含实验三的报告、源代码、样例、截图与测试记录。
