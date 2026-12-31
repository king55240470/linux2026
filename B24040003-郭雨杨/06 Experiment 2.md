# 实验二：Shell 程序设计

姓名：郭雨杨　学号：B24040003　GitHub：jenmax-116

实验日期：2026 年 12 月 30 日　环境：macOS 26.6.2（Apple Silicon），Bash 3.2.57

本实验练习变量、引号、分支、循环和函数。在 [experiment2](experiment2/) 目录运行脚本，`$` 表示命令提示符。[查看 PDF 版](output/pdf/B24040003-郭雨杨-实验二-Shell程序设计.pdf)

## 一、局部变量和环境变量

在 [variables.sh](experiment2/variables.sh) 中按题面赋值，只导出 `var2`。启动子 Bash 后分别输出两个变量，退出后在父 Bash 中再次输出。用尖括号标出变量值的起止位置。

```bash
var1="welcome to use local variable"
var2="I am global varible"
export var2
```

```console
$ ./variables.sh
Child Bash
var1=<>
var2=<I am global varible>
Parent Bash
var1=<welcome to use local variable>
var2=<I am global varible>
```

子 Bash 中 `var1` 展开为空，`var2` 保留了原值。退出后父 Bash 仍能输出两个变量。这里的“局部变量”指未导出的 Shell 变量。脚本用 `<<'CHILD'` 传入命令，防止父 Bash 提前展开变量。

## 二、引号与命令替换

在只含 `a.txt` 和 `b.txt` 的目录里运行 [quotes.sh](experiment2/quotes.sh)。前五行输出用于比较不同引号的作用。下方用 `<user>` 代替本机用户名。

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

```console
$ mkdir quotes
$ touch quotes/a.txt quotes/b.txt
$ (cd quotes && ../quotes.sh)
a.txt b.txt
*
a.txt b.txt
*
$var3
total 0
-rw-r--r--@ 1 <user>  wheel  0 Dec 30 09:59 a.txt
-rw-r--r--@ 1 <user>  wheel  0 Dec 30 09:59 b.txt
a.txt
b.txt
```

`echo *` 和 `echo $var3` 均输出两个文件名。双引号保留变量展开，禁止通配符展开，所以 `echo "$var3"` 输出星号。单引号中的 `$var3` 原样输出。

反引号执行 `ls -l`，`echo "$var4"` 保留换行。最后两行来自 `var5` 指定的 `ls` 命令。

---

## 三、根据系统时间问候

[greeting.sh](experiment2/greeting.sh) 用 `date +%H` 读取两位小时数。赋值时等号两侧不能有空格，否则 Bash 会把 `hour` 当作命令名。

```bash
hour=$(date +%H)
echo "Hour: $hour"
case "$hour" in
    0[1-9]|1[01]) echo "Good morning !!" ;;
    1[2-7])       echo "Good afternoon !!" ;;
    *)            echo "Good evening !!" ;;
esac
```

```console
$ ./greeting.sh
Hour: 09
Good morning !!
```

按题面给出的区间，01 至 11 点判为上午，12 至 17 点判为下午，18 至 23 点及 00 点判为晚上。本机运行时为 09 点。另用临时的 `date` 测试脚本模拟 00 至 23 点，24 个输出均符合题面要求。

## 四、比较两个整数

[compare.sh](experiment2/compare.sh) 用两次 `read -r` 读取输入，检查格式后用 `-gt` 和 `-lt` 做数值比较。用 `printf` 按行送入两个整数，分别验证大于、小于和相等三个分支。

```console
$ printf '8\n2\n' | ./compare.sh
Enter the first integer:
Enter the second integer:
8 is greater than 2
$ printf '%s\n' -3 0 | ./compare.sh
Enter the first integer:
Enter the second integer:
-3 is less than 0
$ printf '6\n6\n' | ./compare.sh
Enter the first integer:
Enter the second integer:
6 is equal to 6
```

三个分支均输出了两个操作数。Shell 区分变量名的大小写，若在后两个分支写成 `$FIRST`，就无法取得保存在 `first` 中的值。

## 五、求一组数的最小值

[minimum.sh](experiment2/minimum.sh) 以第一个数为初值。每次遇到更小的数就更新 `smallest`，这样即使输入全部大于 10000，也能从原数列中选出最小值。

```bash
numbers=(8 2 18 0 -3 87)
smallest=${numbers[0]}
for i in "${numbers[@]}"; do
    if [ "$i" -lt "$smallest" ]; then
        smallest=$i
    fi
done
echo "$smallest"
```

```console
$ ./minimum.sh
-3
```

最小值从 8 更新为 2，读到 18 时保持不变，随后更新为 0 和 -3。最后的 87 大于 -3，结果保持为 -3。

---

## 六、统计当前目录下的可执行文件

[count_exec.sh](experiment2/count_exec.sh) 只检查当前目录。目录上的执行权限表示可以进入该目录，因此先用 `-f` 判断是否为普通文件，再用 `-x` 检查执行权限。

```bash
shopt -s dotglob nullglob
count=0
for file in ./*; do
    if [ -f "$file" ] && [ -x "$file" ]; then
        count=$((count + 1))
    fi
done
echo "Total of $count files executable"
```

```console
$ ./count_exec.sh
Total of 7 files executable
$ mkdir sample
$ (cd sample && ../count_exec.sh)
Total of 0 files executable
$ mkdir sample/subdir
$ touch sample/notes.txt sample/.hidden "sample/run me"
$ chmod +x sample/.hidden "sample/run me"
$ (cd sample && ../count_exec.sh)
Total of 2 files executable
```

脚本目录中有 7 个可执行文件，空目录中有 0 个。加入测试项目后，仅隐藏文件 `.hidden` 和带空格的 `run me` 计入结果。普通文本文件与子目录均未计入。

## 七、用函数判断素数

[prime.sh](experiment2/prime.sh) 先排除小于 2 的整数，再从 2 开始试除。如果一个正整数可以分解为两个大于 1 的因数，其中至少有一个不大于它的平方根。

```bash
prime() {
    [ "$1" -ge 2 ] || return 1
    # 显式指定十进制，带前导零的数也按十进制处理。
    local n=$((10#$1)) j=2
    while (( j <= n / j )); do
        if (( n % j == 0 )); then
            return 1
        fi
        j=$((j + 1))
    done
    return 0
}
```

函数用返回值 0 表示素数，调用处用 `if prime` 选择输出。循环条件包含等号，因此检查 25 时会试到 5。非整数输入会在调用函数前被拒绝。

```console
$ for n in -3 0 1 2 17 25; do ./prime.sh "$n"; done
-3 is not a prime!
0 is not a prime!
1 is not a prime!
2 is a prime!
17 is a prime!
25 is not a prime!
$ ./prime.sh abc
Usage: ./prime.sh integer
```

## 八、实验总结

变量是否导出决定了子 Bash 能否继承它，引用方式决定了变量值中的星号会不会继续展开。统计文件和判断素数时，空目录、带空格的文件名、1 和完全平方数都能用来检验判断条件。
