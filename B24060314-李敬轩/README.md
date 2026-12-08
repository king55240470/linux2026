# Linux 三项实验

李敬轩 · B24060314

## 实验一 · Linux 基本操作

- [运行记录](实验一/运行记录.txt)覆盖目录、文件、用户及组、权限、归档和 grep。
- [目录操作截图](实验一/01-目录操作.png)和[文件操作截图](实验一/02-文件操作.png)均展示独立运行中的命令和输出。
- 在安装 Docker 的 Linux 终端进入 `实验一`，运行以下命令。实验使用 Ubuntu 22.04 的临时容器，在容器内创建 `NY0314` 和 `student`，关闭网络并在退出时清理容器。脚本将归档还原到独立目录，并用 `diff` 核对内容。

```bash
docker run --rm -i --network none --hostname linux-lab -e LANG=C.UTF-8 \
  ubuntu:22.04 bash -s < lab1.sh
```

## 实验二 · Shell 程序设计

在 Bash 中进入 `实验二`。两组演示和五个练习可逐项运行，详见[运行记录](实验二/运行记录.txt)。

```bash
bash variables.sh
bash quotes.sh
bash greeting.sh
printf '%s\n' -2 8 | bash compare.sh
bash minimum.sh
bash count_executable.sh
bash prime.sh 17
```

整数脚本接受有符号 32 位十进制整数。求最小值默认使用讲义中的六个数，也可以在命令后传入一组整数。可执行文件计数以当前目录和当前运行者的执行权限为准，包含隐藏文件。按讲义的小时分段规则，00 点归入晚上。

## 实验三 · C 程序设计

在有 GCC 和 GNU Make 的 Linux 终端进入 `实验三`。使用 `make` 生成三个独立的可执行文件，详见[运行记录](实验三/运行记录.txt)。

```bash
make
printf 'hello world\n' > sample.txt
./show_text sample.txt
./list_files
./change_dir /tmp
make clean
```

`make` 先将各源文件编译为 `.o`，再链接。`make clean` 删除三个中间文件。`list_files` 包含隐藏项，省略 `.` 和 `..`。`change_dir` 打印当前进程切换前后的路径。
