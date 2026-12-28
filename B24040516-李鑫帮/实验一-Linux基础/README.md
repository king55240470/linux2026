# 实验一 Linux 基本命令实验

- 班级学号：B24040516
- 姓名：李鑫帮
- 环境：Ubuntu 22.04 LTS（bash 5.1），用户 `B24040516`

## 一、实验目的

熟悉 Linux 操作系统环境，掌握基本命令、文件权限管理、文件与目录操作、用户管理、压缩归档以及 grep 正则查找。

## 二、实验步骤与结果

### （1）目录操作

```bash
pwd
cd ~
mkdir 0516
cd 0516
mkdir cs
ls
rmdir cs
ls
```

运行结果：`mkdir 0516` 创建学号后四位目录，`mkdir cs` 后在目录中看到 `cs`；`rmdir cs` 删除空目录后 `ls` 无输出，说明目录已删空。

![目录操作](images/exp1_dir.png)

### （2）文件操作

```bash
cd ~
touch lixinbang.txt
ls
echo "hello world" > 0516.txt
cat 0516.txt
cp lixinbang.txt 0516_copy.txt
mv lixinbang.txt 0516_newname.txt
ls
```

结果：`cat 0516.txt` 输出 `hello world`；`lixinbang.txt` 被重命名为 `0516_newname.txt`，并保留了副本 `0516_copy.txt`。文件名中带有本人姓名拼音和学号后四位。

![文件操作](images/exp1_file.png)

### （3）用户管理

该步骤需要 root 权限，在个人 Ubuntu 虚拟机中执行（`sudo su root` 后输入当前用户的密码）：

```bash
whoami                 # B24040516
sudo su root
groupadd student
adduser NY0516
usermod -g student NY0516
su NY0516
cd ~
touch NY0516.txt
ls -l
```

`ls -l NY0516.txt` 可以看到文件所有者是 `NY0516`，所属组是 `student`，验证了用户和组的创建及切换。本步涉及系统用户，未在共享实验服务器上执行，命令均来自实验讲义。

### （4）权限管理

```bash
touch demo
chmod 777 demo
chmod a-x demo      # rw-rw-rw-
chmod go-w demo     # rw-r--r--
chmod g+w demo      # rw-rw-r--
chmod a= demo       # ---------
chmod +t demo       # --------T
chmod u+s demo      # --S-----T
chmod u+rx demo     # -r-s-----T
chmod g+rws demo    # -r-srwS--T
```

每步执行 `ls -l demo` 的实际结果：

```
-rwxrwxrwx 1 B24040516 B24040516 0 Dec 23 15:32 demo
-rw-rw-rw- 1 B24040516 B24040516 0 Dec 23 15:32 demo
-rw-r--r-- 1 B24040516 B24040516 0 Dec 23 15:32 demo
-rw-rw-r-- 1 B24040516 B24040516 0 Dec 23 15:32 demo
---------- 1 B24040516 B24040516 0 Dec 23 15:32 demo
---------T 1 B24040516 B24040516 0 Dec 23 15:32 demo
---S-----T 1 B24040516 B24040516 0 Dec 23 15:32 demo
-r-s-----T 1 B24040516 B24040516 0 Dec 23 15:32 demo
-r-srwS--T 1 B24040516 B24040516 0 Dec 23 15:32 demo
```

说明：`+t` 设置粘滞位（other 的 x 位显示为 T）；`u+s` 设置 setuid（user 的 x 位显示为 S）；`g+rws` 设置 setgid，组位中 x 置位时显示为 s，未置位时显示为 S。

![权限管理](images/exp1_perm.png)

### （5）压缩归档与 grep

```bash
mkdir others
touch others/a others/b
tar -czvf backup.tar.gz others
ls -l
tar -xzvf backup.tar.gz
ls -l
```

`tar -czvf` 将 `others/` 打包压缩为 `backup.tar.gz`；删除 `others` 后 `tar -xzvf` 可以恢复出 `others/a`、`others/b`，验证了压缩包可正常解压。

`textfile` 内容：
```
no, I study in njupt.
this line ends with 00
this line ends with .00
I am 25 years old.
He is 15. It is 16.00
wy is the short of my name.
```

grep 结果：

```
$ grep '^n' textfile
no, I study in njupt.
$ grep '\.00$' textfile
this line ends with .00
He is 15. It is 16.00
$ grep '5\..' textfile
He is 15. It is 16.00
$ grep '^[wy]' textfile
wy is the short of my name.
```

- `'^n'`：以 n 开头；
- `'\.00$'`：以 `.00` 结尾（点号转义）；
- `'5\..'`：数字 5 后跟一个点，再跟任意一个字符；
- `'^[wy]'`：以 w 或 y 开头。

![tar 与 grep](images/exp1_other.png)

## 三、实验小结

通过本实验掌握了 Linux 路径、文件、权限和压缩等常用操作。印象较深的是 `chmod` 的各种符号表示：`u+s`、`g+s`、`+t` 在 `ls -l` 中分别显示为 `s/S/T`，要结合 x 位是否置位判断；grep 中正则的点号要转义、`^` 与 `$` 表示行首行尾。脚本和命令都在真实终端中运行并保存了结果，命令可复现。
