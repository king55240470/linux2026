# 实验二　Shell 程序设计

谷天锐 · B24040417

在本目录用 `bash 脚本名` 运行。下述结果来自 [运行记录](results.txt)。

## 1. 局部变量与环境变量

运行 [variables.sh](variables.sh)。父 Shell 给两个变量赋值，只对 var2 执行 export，再启动子 Bash 输出它们。子 Bash 退出后，父进程再次输出两个变量。

| 变量 | 子 Bash | 父 Bash |
| --- | --- | --- |
| var1 | 空行 | welcome to use local variable |
| var2 | I am global varible | I am global varible |

普通 Shell 变量留在当前 Shell 中，导出的变量随环境传给新启动的 Bash。输出中的 varible 沿用题目给定字符串。

## 2. 引号与命令替换

在只有 a、b 两个空文件的目录中执行 [quotes.sh](quotes.sh)。

| 写法 | 输出 |
| --- | --- |
| `echo *` | a b |
| `echo "*"` | * |
| `var3="*"` 后执行 `echo $var3` | a b |
| `echo "$var3"` | * |
| `echo '$var3'` | $var3 |

未加引号时，变量展开得到的星号会继续参与文件名匹配。双引号允许变量展开，同时阻止通配符展开。单引号保留美元符号和变量名。

反引号捕获 `ls -l` 的标准输出，赋给 var4。用双引号输出 var4，两个文件的属性仍分行显示。将 var5 赋值为 ls 后，在反引号中执行它，结果为分两行显示的 a 和 b。

## 3. 控制语句与函数

| 文件 | 运行方法 | 结果 |
| --- | --- | --- |
| [greet.sh](greet.sh) | `bash greet.sh` | 测试时为 01 时，输出 Good morning !! |
| [compare.sh](compare.sh) | `bash compare.sh` 后逐行输入两个整数 | 4 小于 7，8 大于 2，3 等于 3 |
| [minimum.sh](minimum.sh) | `bash minimum.sh` | 8、2、18、0、−3、87 中最小值为 −3 |
| [count.sh](count.sh) | 在测试目录执行 `bash ../count.sh` | 两个可执行普通文件，输出 Total of 2 files executable |
| [prime.sh](prime.sh) | `bash prime.sh 17` | 17 is a prime! |

时间脚本按题目分段。01 至 11 时为上午，12 至 17 时为下午，18 至 23 时及 00 时为晚上。赋值号两侧不能加空格。比较脚本统一使用小写 first，避免较小和相等分支输出空变量。

### 边界测试

- 传入 20000 和 15000 时，最小值为 15000。以首个参数初始化，避免固定初值 10000 被误报为最小值。
- 计数目录包含带空格的可执行文件、隐藏可执行文件、普通文件和目录。用 `-f` 与 `-x` 同时检查，排除仅具有进入权限的目录。启用 dotglob 和 nullglob 以处理隐藏项和空目录。
- 素数函数以返回状态 0 表示成立。−3、0、1、9 和 49 均判为非素数，2 和 17 判为素数。只需试除到平方根，循环使用 `j <= n/j`，因此不会漏掉 49 的因数 7。
