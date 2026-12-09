# Experiment 2: Shell 程序设计

| 项目 | 内容 |
|------|------|
| 姓名 | 卞晨蕾 |
| 学号 | B24040401 |
| 日期 | 2026-11-11 |

---

## 1. Objective

通过实验巩固 Shell 脚本的基本语法，加深对 Shell 编程知识的理解，掌握变量、引号、控制语句与函数的编写方法。

## 2. Requirement

- 掌握局部变量与环境变量的区别
- 理解单引号、双引号、反引号的作用
- 掌握 case、if-elif、for、while 等控制语句
- 掌握 Shell 函数的定义与调用

---

## 3. Experiment Step

### (1) Local and Environment Variable

依次输入以下命令：

```bash
$ var1="welcome to use local variable"
$ var2="I am global variable"
$ export var2
$ bash
$ echo "$var1"
$ echo "$var2"
$ exit
$ echo "$var1"
$ echo "$var2"
```

用 `export` 将 var2 导出为环境变量后，进入子 shell：var1 作为局部变量在子 shell 中不可见，输出为空；var2 作为环境变量被子进程继承，可正常输出。退出子 shell 后，父 shell 中两个变量均可正常输出。

实验截图：

![局部变量与环境变量](联想截图_20261111155959.png)

### (2) Quotation Mark

依次输入以下命令：

```bash
$ echo *
$ echo "*"
$ var3="*"
$ echo $var3
$ echo "$var3"
$ echo '$var3'
$ var4=`ls -l`
$ echo "$var4"
$ var5=ls
$ echo "`$var5`"
```

无引号时 `*` 作为通配符展开；双引号抑制通配符但仍解析变量与命令替换；单引号内所有字符原样输出，不解析变量；反引号（命令替换符）用于执行命令并将结果赋值给变量。

实验截图：

![引号的作用](联想截图_20261111160536.png)

### (3) case 语句

编写脚本 `greet.sh`，用 `date +%H` 获取当前小时，通过 case 多分支输出不同问候语：

```bash
#!/bin/bash
hour=`date +%H`
case $hour in
0[1-9]|1[01])
    echo "Good morning !!"
    ;;
1[2-7])
    echo "Good afternoon !!"
    ;;
*)
    echo "Good evening !!"
    ;;
esac
```

赋予执行权限并运行：

```bash
$ gedit greet.sh
$ chmod +x greet.sh
$ ./greet.sh
```

实验截图：

![greet.sh 脚本内容](联想截图_20261111160616.png)

![greet.sh 运行结果](联想截图_20261111160718.png)

### (4) if-elif 语句

编写脚本 `compare.sh`，读取键盘输入的两个整数并比较大小：

```bash
#!/bin/bash
echo "请输入第一个整数:"
read a
echo "请输入第二个整数:"
read b
if [ $a -gt $b ];then
    echo "$a > $b"
elif [ $a -lt $b ];then
    echo "$a < $b"
else
    echo "$a = $b"
fi
```

赋予执行权限并运行：

```bash
$ gedit compare.sh
$ chmod +x compare.sh
$ ./compare.sh
```

输入 10 与 20，输出 `10 < 20`。

实验截图：

![compare.sh 脚本内容](联想截图_20261111160739.png)

![compare.sh 运行结果](联想截图_20261111160904.png)

### (5) for 循环

编写脚本 `min.sh`，在一组数字中找出最小值：

```bash
#!/bin/bash
smallest=10000
for i in 12 5 47 9 33
do
    if [ $i -lt $smallest ]
    then
        smallest=$i
    fi
done
echo "最小值是: $smallest"
```

赋予执行权限并运行：

```bash
$ gedit min.sh
$ chmod +x min.sh
$ ./min.sh
```

编写脚本 `countfile.sh`，遍历当前目录并用 `-f` 判断普通文件，用 `expr` 累加计数：

```bash
#!/bin/bash
count=0
for f in *
do
    if [ -f "$f" ]
    then
        count=`expr $count + 1`
    fi
done
echo "当前目录文件总数: $count"
```

赋予执行权限并运行：

```bash
$ gedit countfile.sh
$ chmod +x countfile.sh
$ ./countfile.sh
```

实验截图：

![min.sh 脚本内容](联想截图_20261111160926.png)

![min.sh 运行结果](联想截图_20261111161002.png)

![countfile.sh 脚本内容](联想截图_20261111161026.png)

![countfile.sh 运行结果](联想截图_20261111161058.png)

### (6) Shell 函数

编写脚本 `prime.sh`，定义 `isPrime()` 函数判断质数，用 `return` 返回状态（0 为质数、1 为非质数），再由 `if` 依据函数的返回状态给出结论：

```bash
#!/bin/bash
isPrime(){
    n=$1
    if [ $n -lt 2 ];then
        return 1
    fi
    for((i=2;i*i<=n;i++))
    do
        if [ $((n%i)) -eq 0 ];then
            return 1
        fi
    done
    return 0
}
echo "请输入一个数字："
read num
if isPrime $num
then
    echo "$num 是质数"
else
    echo "$num 不是质数"
fi
```

赋予执行权限并运行，分别输入 7 和 8：

```bash
$ gedit prime.sh
$ chmod +x prime.sh
$ ./prime.sh
```

实验截图：

![prime.sh 脚本内容](联想截图_20261111161119.png)

![prime.sh 运行结果](联想截图_20261111161216.png)

## 4. 实验总结

1. 局部变量只在当前 shell 有效，经 `export` 导出为环境变量后才能被子进程继承。
2. 单引号完全屏蔽解析，双引号保留变量与命令替换但抑制通配符，反引号用于命令替换。
3. 编写脚本时须注意：`[ ]` 内侧要留空格，`expr` 的运算符两侧要留空格，反引号与单引号不可混用——这些都是本次实验中实际遇到的易错点。
4. case、if-elif、for、while 与函数配合 `return` 返回状态、由 `if` 判断的写法，已经能满足大部分自动化脚本的需求。
