# Experiment 1: Linux 基本命令

| 项目 | 内容 |
|------|------|
| 姓名 | 卞晨蕾 |
| 学号 | B24040401 |
| 日期 | 2026-10-11 |

---

## 1. Objective

通过实验熟悉 Linux 操作系统环境，掌握 Linux 基本命令的使用。

## 2. Requirement

- 掌握 Linux 文件权限管理
- 掌握基本文件与目录操作
- Linux 用户管理
- 文件压缩与归档

---

## 3. Experiment Step

### (1) Directory Operation

依次输入以下命令：

```bash
$ pwd
$ cd ~
$ mkdir 0401
$ cd 0401
$ mkdir cs
$ ls
$ rmdir cs
$ ls
```

实验截图：

![目录操作](联想截图_20261010163300.png)

### (2) File Operation

依次输入以下命令：

```bash
$ cd ~
$ touch 卞晨蕾.txt
$ ls
$ echo "hello world" > 0401.txt
$ cat 0401.txt
$ cp 卞晨蕾.txt 0401_copy.txt
$ mv 卞晨蕾.txt 0401_newname.txt
$ ls
```

实验截图：

![文件操作](联想截图_20261010164344.png)

### (3) User Management

> 注意：以下命令中 NY0401 的 0401 为学号后四位。

```bash
$ whoami
$ sudo su root
# groupadd student
# whoami
# adduser NY0401
# usermod -g student NY0401
# su NY0401
$ cd ~
$ touch NY0401.txt
$ ls -l
```

实验截图：

![用户管理 1](联想截图_20261010165546.png)

![用户管理 2](联想截图_20261010165615.png)

### (4) Permission Management

依次输入以下命令，每输入一行后执行 `ls -l demo` 查看结果：

```bash
$ touch demo
$ chmod 777 demo      # 结果: -rwxrwxrwx
$ chmod a-x demo      # 结果: -rw-rw-rw-
$ chmod go-w demo     # 结果: -rw-r--r--
$ chmod g+w demo      # 结果: -rw-rw-r--
$ chmod a= demo        # 结果: ----------
$ chmod +t demo        # 结果: --------T
$ chmod u+s demo       # 结果: --S-----T
$ chmod u+rx demo      # 结果: r-s-----T
$ chmod g+rws demo     # 结果: r-srwS--T
```

实验截图：

![权限管理](联想截图_20261010170219.png)

### (5) Other Management

创建 `others` 文件夹及其中文件，执行打包与解包：

```bash
$ mkdir others
$ cd others
$ touch a.txt b.txt
$ cd ..
$ tar -czvf backup.tar.gz others
$ ls -l
$ tar -xzvf backup.tar.gz
$ ls -l
```

创建 `textfile` 文件并执行 grep 搜索：

```bash
$ grep '^n' textfile
$ grep '\.00$' textfile
$ grep '5\..' textfile
$ grep '^[wy]' textfile
```

实验截图：

![tar 打包解包](联想截图_20261010170818.png)

![grep 搜索](联想截图_20261010170843.png)

