# 实验二 Shell 程序设计实验

- 班级学号：B24040516　姓名：李鑫帮
- 环境：Ubuntu 22.04 LTS，bash 5.1

## 一、实验目的

巩固 shell 程序设计语言基本语法：局部变量与环境变量、引号的作用、控制语句（if/case/for/while）、函数。

## 二、实验内容

| 脚本 | 功能 |
|---|---|
| `greeting.sh` | 根据系统时间输出 Good morning / Good afternoon / Good evening |
| `compare.sh` | 输入两个整数并比较大小 |
| `min.sh` | 从 8 2 18 0 -3 87 中找最小值 |
| `count_exec.sh` | 统计当前目录下可执行文件的个数 |
| `prime.sh` | 用函数判断一个数是否为素数 |

## 三、处理说明

- 讲义中的 `hour = \`date +%H\`` 在等号两边不能有空格（shell 中会当成命令），已改成 `hour=$(date +%H)`，并用 `if/elif/else` 实现（也可以用 `case`）。
- 比较脚本中 `$FIRST` 大小写不一致会导致输出变量为空，统一改为小写 `$first`。
- `expr` 运算的 `+` 两边必须有空格；本实验用 `$(( ))` 实现，避免空格问题。
- 素数函数用 `return 1/0` 返回结果，通过 `$?` 判断；对小于 2 的数直接判定为不是素数。

## 四、运行结果

```
$ bash greeting.sh
Good afternoon !!
$ bash min.sh
The smallest number is: -3
$ bash prime.sh 7
7 is a prime!
$ bash prime.sh 9
9 is not a prime!
$ printf "5\n3\n" | bash compare.sh
Enter the first integer:
Enter the second integer:
5 is greater than 3
$ bash count_exec.sh
Total of 5 files executable
```

![实验二运行结果](images/exp2_run.png)

## 五、实验小结

通过本实验理解了 shell 中局部变量（只在当前 shell 有效）与环境变量（`export` 后子 shell 可见）的区别；双引号会解析变量、单引号原样输出、反引号/`$()` 执行命令替换。控制语句里 `[ ]` 两侧空格和变量加双引号能避免很多边界错误。`count_exec.sh` 中 `test -x` 判断可执行权限，配合 `-f` 只统计普通文件。
