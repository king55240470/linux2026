# 实验二 Shell 程序设计

> 学号：B24040326　姓名：黄景煊

## 脚本清单

| 脚本 | 功能 | 涉及知识点 |
|------|------|-----------|
| `1_time_greeting.sh` | 获取系统时间，判断上午/下午/晚上并输出问候语 | 命令替换、`case` 分支 |
| `2_compare.sh` | 输入两个整数，比较大小并输出结果 | `read`、`if/elif/else`、整数比较 |
| `3_find_min.sh` | 从若干整数中找出最小值 | `for` 循环、`test` 比较 |
| `4_exec_count.sh` | 统计当前目录下可执行文件的个数 | `for` 遍历、`test -x`、`expr` 运算 |
| `5_prime.sh` | 用函数判断一个数是否为素数并调用 | 函数、`while`、`return`、`$?` |

## 运行方法

```bash
# 给脚本添加可执行权限（可选，也可直接用 bash 调用）
chmod +x *.sh

bash 1_time_greeting.sh
bash 2_compare.sh
bash 3_find_min.sh
bash 4_exec_count.sh
bash 5_prime.sh 17      # 传入待判断的整数
```
