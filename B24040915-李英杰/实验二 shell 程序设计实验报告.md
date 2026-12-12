
## 一、实验目的

巩固 Shell 程序设计的基本语法，理解 Shell 变量与环境变量的区别，掌握引号、控制语句和函数的用法。

## 二、实验环境

- 操作系统：Rocky9
- Bash 版本：5.1.8(1)-release

## 三、实验内容、步骤与结果

### 3.1 Shell 变量与环境变量

在父 Bash 中定义 `var1` 和 `var2`，通过 `export var2` 导出 `var2`。进入子 Bash，分别执行 `echo "$var1"` 和 `echo "$var2"`。执行 `exit` 返回父 Bash，再执行同样的命令。

| 执行位置       | `var1` 的实际输出                  | `var2` 的实际输出        |
| ---------- | ----------------------------- | ------------------- |
| 子 Bash     |                               | I am global varible |
| 返回父 Bash 后 | welcome to use local variable | I am global varible |

![目录操作截图](images/6.png)

**结果分析**：父 Bash 能读取自己定义的两个变量。严格来说，Shell 变量默认属于当前 Shell；`export` 会让变量进入环境，使后续启动的子进程继承它。

### 3.2 引号的作用

依次运行下列命令，记录实际输出。

```bash
echo *
echo "*"
var3="*"
echo $var3
echo "$var3"
echo '$var3'

var4=`ls -l`
echo "$var4"
var5=ls
echo "`$var5`"
```

![目录操作截图](images/7.png)

**结果分析**：假设当前目录中有若干文件，执行：

```
echo *
```

会输出当前目录中的文件名，因为未加引号的 `*` 会被 Shell 展开成匹配的文件名。

```
echo "*"
```

输出：

```
*
```

双引号阻止 `*` 展开。

接着执行：

```
var3="*"
echo $var3
echo "$var3"
echo '$var3'
```

第一条 `echo` 输出当前目录的文件名。变量展开后，未加引号的 `*` 还会继续进行路径名展开。

第二条输出：

```
*
```

双引号阻止变量内容中的 `*` 被展开。

第三条输出：

```
$var3
```

单引号保留其中的字面内容，不执行变量展开。

再执行：

```
var4=`ls -l`
echo "$var4"
```

`var4` 保存 `ls -l` 命令的输出，`echo` 会显示文件的详细列表，包含权限、大小和名称等信息。由于 `echo` 中的变量使用双引号，输出中的空格和换行会保留。

最后执行：

```
var5=ls
echo "`$var5`"
```

预期会输出当前目录的文件名列表。Shell 先展开 `$var5` 得到 `ls`，再通过反引号执行这个命令。现在更常见的命令替换写法是 `$(...)`，但这道实验使用反引号来展示命令替换。

### 3.3 根据系统时间判断时段

使用 `date +%H` 获取小时数，再用 `case` 匹配上午、下午和晚上。其中报告应写明各分支实际采用的小时范围。

```bash
#!/bin/bash

hour=$(date +%H)

case $hour in
  0[5-9]|1[01])
    echo "Good morning!"
    ;;
  1[2-7])
    echo "Good afternoon!"
    ;;
  *)
    echo "Good evening!"
    ;;
esac

```

![目录操作截图](images/8.png)

**结果分析**：`date +%H` 返回 24 小时制的小时，通常是 `00` 到 `23`。`case` 根据小时字符串匹配对应模式。

### 3.4 比较两个整数

读取两个整数，使用 `if / elif / else` 分别处理大于、小于和等于三种情况。

```bash
#!/bin/bash

echo "Enter the first integer:"
read first
echo "Enter the second integer:"
read second
if [ "$first" -gt "$second" ]
	then
		echo "$first is greater than $second"
	elif [ "$first" -lt "$second" ]
then
	echo "$first is less than $second"
else
	echo "$first is equal to $second"
fi
```

![目录操作截图](images/9.png)

**结果分析**:脚本通过 `-gt`、`-lt` 分别判断整数是否大于或小于。两者都不成立时，两个数相等。PDF 的小于和等于分支使用了 `$FIRST`，但前面读取的是小写变量 `first`。Shell 变量名区分大小写，所以应改为 `$first`，否则输出的第一个数会是空的

### 3.5 寻找最小值

用 `for` 循环遍历 `8 2 18 0 -3 87`，比较当前元素和已知最小值，并在需要时更新最小值。

```bash
#!/bin/bash
smallest=10000
for i in 8 2 18 0 -3 87
do
if test $i -lt $smallest
then
  smallest=$i
fi
done
echo $smallest
```

![目录操作截图](images/10.png)

**结果分析**:程序从初始值 `10000` 开始，把每个数与当前最小值比较。遇到更小的数时更新 `smallest`，最后得到 `-3`。

### 3.6 统计当前目录下的可执行文件

遍历当前目录中的匹配项，判断哪些是可执行文件，并累加计数。若按普通文件统计，可用 `-f` 和 `-x` 同时判断。

```bash
#!/bin/bash
count=0
for i in *
  do
if test -x $i
then
  count=`expr $count + 1`
fi
done
echo Total of $count files executable
```

![目录操作截图](images/11.png)

**结果分析**:数字取决于运行目录中的文件和权限。`test -x 文件名` 在该文件对当前用户可执行时返回真，循环就把计数加一。

### 3.7 编写并调用素数判断函数

将素数判断写成函数，通过参数传入整数，并根据函数的返回状态输出判断结果。

```bash
#!/bin/bash
prime( )
{
	flag=1
	j=2
	while [ $j -le `expr $1 / 2` ]
	  do
	    if [ `expr $1 % $j` -eq 0 ]
		  then
			flag=0
			break
		fi
		j=`expr $j + 1`
	  done
	  if [ $flag -eq 1 ]
		then
		  return 1
		else
		  return 0
	  fi
}
prime $1
if [ $? -eq 1 ]
	then
	  echo "$1 is a prime!"
	else
	  echo "$1 is not a prime!"
fi
```

![目录操作截图](images/12.png)

**结果分析**:函数尝试用从 `2` 到整数一半之间的数去除输入。如果找到一个整除因子，就把标志设为 `0`，判断为合数；没有找到则判断为素数。

## 四、实验总结

通过本次实验，我掌握了 Shell 变量和环境变量的基本用法。进入子 Bash 后，只有通过 `export` 导出的实验变量能够被继承。我也通过对照命令输出理解了三种引号的作用：单引号保留字面内容，双引号允许变量展开并阻止通配符展开，反引号则用于获取命令的输出。
