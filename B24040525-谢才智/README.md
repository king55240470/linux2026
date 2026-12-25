# Linux编程 实验作业（B24040525 谢才智）

本目录为 Linux 课程的三个实验作业，按实验一/实验二/实验三分开存放。

| 目录 | 内容 | 文件 |
|---|---|---|
| `实验一/` | Linux 基础操作：目录、文件、用户、权限、压缩打包、grep | 真实终端截图（`*.png`）＋ `实验报告.md` ＋ `textfile` |
| `实验二/` | shell 程序设计：局部/环境变量、引号、控制语句、函数 | 7 个 `.sh` 脚本 ＋ `运行结果.md` |
| `实验三/` | C 程序设计 + make：文件显示、列目录、切换目录 | `mycat.c` `myls.c` `mychdir.c` `Makefile` `sample.txt` ＋ `运行结果.md` |

## 实验环境

- Ubuntu 24.04.4 LTS（VMware 虚拟机），bash 5.2，gcc 13.3.0，GNU Make 4.3
- 全部程序均在 Ubuntu 中真实编译/运行，输出见各实验目录的 `运行结果.md`

## 快速运行

```bash
# 实验二
cd 实验二
chmod +x *.sh
./exp2_1_local_env.sh
./exp2_2_quotes.sh
./exp2_3_greeting.sh
printf '5\n3\n' | ./exp2_4_compare.sh
./exp2_5_min.sh
./exp2_6_count_exec.sh
./exp2_7_prime.sh 17

# 实验三
cd ../实验三
make            # 先生成 .o，再链接生成 mycat / myls / mychdir
./mycat sample.txt
./myls
./mychdir /tmp
make clean      # 删除中间文件 .o
```

## GitHub 提交步骤（对应老师 github-作业提交.pdf）

1. 在 GitHub 上 Fork 仓库 `https://github.com/king55240470/lei_course2024.git` 到自己的账号；
2. 克隆自己账号下的仓库：`git clone https://github.com/<你的用户名>/lei_course2024.git`；
3. 把本目录 `B24040525-谢才智` 整个放进克隆仓库的根目录；
4. 执行：
   ```bash
   git add .
   git commit -m "B24040525-谢才智的作业提交"
   git push origin main
   ```
5. 回到 GitHub 自己仓库点击 New pull request，向老师仓库提交 PR。
