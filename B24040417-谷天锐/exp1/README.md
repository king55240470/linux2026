# 实验一　Linux 基本操作

谷天锐 · B24040417

## 1. 目录操作

学号末四位为 `0417`，前导零是目录名的一部分。进入主目录后建立 `0417/cs`，第一次执行 `ls` 输出 `cs`。用 `rmdir` 删除空目录后，第二次执行 `ls` 没有输出。以下两张图是 Bash 实际命令与输出日志的页面截图，完整记录见 [session.txt](session.txt)。

![目录操作命令与结果](a.png)

## 2. 文件操作

![文件操作命令与结果](b.png)

`echo` 把 hello world 写入 `0417.txt`。后续复制和重命名操作的源文件均为最初创建的空文件 `谷天锐.txt`，因此两个新文件都为空。复制保留原名，重命名之后原名消失。

## 3. 用户与组

在临时 Ubuntu 根目录中以 lab 身份进行普通操作，再由隔离环境切换到 root 和 NY0417，代替交互式 sudo、su。创建账号时禁用密码登录，实验完成后销毁临时环境。

```bash
groupadd student
whoami
adduser --allow-bad-names --disabled-password --gecos '' NY0417
usermod -g student NY0417
id NY0417
```

切换身份后，执行 `whoami`、`cd ~`、`touch NY0417.txt` 和 `ls -l`，得到以下记录。

```text
NY0417
-rw-r--r-- 1 NY0417 student 0 Dec 26 17:11 NY0417.txt
```

`id` 中的主组是 `gid=1001(student)`。新文件的属主、属组与创建进程的身份一致。

## 4. 权限变化

对同一文件连续操作，每一步后都运行 `ls -l demo`。下表略去文件类型列。

| 操作 | 权限位 |
| --- | --- |
| `touch demo` | `rw-r--r--` |
| `chmod 777 demo` | `rwxrwxrwx` |
| `chmod a-x demo` | `rw-rw-rw-` |
| `chmod go-w demo` | `rw-r--r--` |
| `chmod g+w demo` | `rw-rw-r--` |
| `chmod a= demo` | `---------` |
| `chmod +t demo` | `--------T` |
| `chmod u+s demo` | `--S-----T` |
| `chmod u+rx demo` | `r-s-----T` |
| `chmod g+rws demo` | `r-srwS--T` |

大写 S、T 表示设置了特殊位，但对应位置没有执行权限。添加属主执行权限后，第一个 S 变成 s。最后一次操作增加组读写权限和组 ID 位，未增加组执行权限，所以组内仍显示大写 S。

## 5. 归档与检索

在主目录创建 `others`，进入其中创建 `one` 和 `two`，返回上一级执行以下命令。

```bash
tar -czvf backup.tar.gz others
ls -l
tar -xzvf backup.tar.gz
ls -l
```

压缩包大小为 161 字节。解压列出了目录及两个文件。原目录仍存在，同路径文件被展开到原位置，顶层没有多出第二个 others，归档仍保留。

对 [textfile](textfile) 执行四条命令，按行号核对如下。

| 命令 | 命中行 | 原因 |
| --- | --- | --- |
| `grep '^n' textfile` | 1 | 首字符为 n |
| `grep '\.00$' textfile` | 3、5 | 末尾必须有字面小数点，排除第 2 行 |
| `grep '5\..' textfile` | 5 | 15 后有句点和空格 |
| `grep '^[wy]' textfile` | 6 | 首字符为 w 或 y |

最值得区分的是第三条命令中相邻的两个点。前一个点被转义，后一个点可以匹配空格。因此第 5 行中的 `15. It` 命中，而第 4 行中的 `25 years` 不命中。
