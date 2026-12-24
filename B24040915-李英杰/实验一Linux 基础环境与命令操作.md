
## 1. 实验目的与要求

### 1.1 实验目的
- 熟悉 Linux 操作系统环境，熟练掌握常用 Linux 基础命令的使用方法。

### 1.2 实验要求
- 掌握 Linux 文件与目录的创建、删除、移动和复制等基本操作。
- 掌握 Linux 用户与用户组的创建、修改及权限划分。
- 掌握 Linux 文件普通权限（r/w/x）与特殊权限（SUID/SGID/Sticky Bit）的配置管理。
- 掌握使用 tar 命令进行文件的归档与 gzip 压缩解压。
- 掌握利用 grep 命令结合基础正则表达式进行文本筛选。

---

## 2. 实验步骤与结果记录

### 2.1 目录操作
在主目录下建立以学号后 4 位命名的目录，并在其中创建及删除子目录。

**执行命令：**

\`\`\`bash
pwd
cd ~
mkdir 0101
cd 0101
mkdir cs
ls
rmdir cs
ls
\`\`\`

**运行截图：**
![目录操作截图](images/1.png)

---

### 2.2 文件操作
测试普通文件的创建、重定向输出、复制与移动/重命名操作。

**执行命令：**
\`\`\`bash
cd ~
touch liyingjie.txt
ls
echo "hello world" > 0915.txt
cat 0915.txt
cp liyingjie.txt 0915_copy.txt
mv liyingjie.txt 0915_newname.txt
ls
\`\`\`

**运行截图：**
![文件操作截图](images/2.png)

---

### 2.3 用户与组管理
使用 root 权限创建 `student` 用户组及 `NY0101` 用户，变更组关系后切换至该用户创建测试文件。

**执行命令：**
\`\`\`bash
whoami
sudo su - root
groupadd student
whoami
adduser NY0915
usermod -g student NY0915
su - NY0915
cd ~
touch NY0915.txt
ls -l NY0915.txt
\`\`\`

**运行结果与属性解析：**
- 文件属主：`NY0915`
- 文件属组：`student`

**运行截图：**
![用户管理截图](images/3.png)

---

### 2.4 权限管理
通过 `chmod` 命令逐步调整 `demo` 文件的普通权限与特殊权限位，并验证权限字符变化。

| 步骤 | 命令 | 权限位预期/实际结果 | 说明 |
| :--- | :--- | :--- | :--- |
| 1 | `touch demo` | 根据 umask 决定 | 初始创建文件 |
| 2 | `chmod 777 demo` | `-rwxrwxrwx` | 赋予所有用户全部权限 |
| 3 | `chmod a-x demo` | `-rw-rw-rw-` | 剥夺所有用户的执行权限 |
| 4 | `chmod go-w demo` | `-rw-r--r--` | 剥夺组用户与其他用户的写权限 |
| 5 | `chmod g+w demo` | `-rw-rw-r--` | 赋予属组写权限 |
| 6 | `chmod a= demo` | `----------` | 清空所有权限 |
| 7 | `chmod +t demo` | `---------T` | 开启粘滞位（Sticky Bit，无 x 时显示为 T） |
| 8 | `chmod u+s demo` | `---S-----T` | 开启 SUID（无 x 时显示为大写 S） |
| 9 | `chmod u+rx demo` | `-r-s-----T` | 赋予属主读与执行权（SUID 随 x 变为小写 s） |
| 10 | `chmod g+rws demo` | `-r-srws--T` | 赋予属组读写执行并启用 SGID |

**运行截图：**
![权限管理截图](images/4.png)

---

### 2.5 归档压缩与文本检索

#### 2.5.1 tar 文件归档与解压
**执行命令：**
\`\`\`bash
cd ~
mkdir others
touch others/file1.txt others/file2.txt
tar -czvf backup.tar.gz others
ls -l backup.tar.gz
tar -xzvf backup.tar.gz
ls -l
\`\`\`

**运行截图：**
![归档压缩截图](images/5.png)

#### 2.5.2 grep 正则检索
测试文件 `textfile` 包含指定的多行测试样本。

**检索命令及匹配结果：**
1. 查找以 `n` 开头的行：
   \`\`\`bash
   grep '^n' textfile
   # 匹配结果：no, I study in njupt.
   \`\`\`
2. 查找以 `.00` 结尾的行：
   \`\`\`bash
   grep '\.00$' textfile
   # 匹配结果：this line ends with.00 / He is 15. It is 16.00
   \`\`\`
3. 查找包含 `5.` 后紧跟任意字符的行：
   \`\`\`bash
   grep '5\..' textfile
   # 匹配结果：He is 15. It is 16.00
   \`\`\`
4. 查找以 `w` 或 `y` 开头的行：
   \`\`\`bash
   grep '^[wy]' textfile
   # 匹配结果：wy is the short of my name.
   \`\`\`

**运行截图：**
![Grep检索截图](images/5.png)

---

## 3. 问题分析与实验体会

1. **特殊权限显示大小写分析**：在步骤 2.4 中，当属主未分配 `x` 执行权限时设置 SUID，权限位显示为大写 `S`；只有当同时具备 `x` 权限时才显示为小写 `s`。Sticky Bit 的 `t` 与 `T` 呈现同等规律。
2. **Rocky Linux 9 命令兼容性**：Rocky Linux 9 遵循 RHEL 体系，`adduser` 实际上是指向 `useradd` 的软链接，与 Debian/Ubuntu 系统下的交互式 Perl 脚本存在差异，在执行时不会要求输入额外个人详细信息，符合企业级 Linux 的管理行为。