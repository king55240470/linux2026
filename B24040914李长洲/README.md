# 实验二：Shell 程序设计

- **姓名**：李长洲
- **学号**：B24040914
- **GitHub**：Zh0uker
- **实验环境**：VMware Workstation，Ubuntu 22.04.4 LTS（`zok-virtual-machine`，账号 `zok`）
- **完成日期**：2026-12-25

## 实验报告

[实验二_Shell程序设计实验报告.pdf](实验二_Shell程序设计实验报告.pdf)（10 页）

报告记录变量作用域、引号与通配符展开、命令替换，以及五个 Shell 程序的源码、核心逻辑、边界测试与总结。

## 源代码

五个 Bash 脚本均位于 [exp2](exp2/)，使用纯 Bash 实现并经 `bash -n` 语法检查：

| 脚本 | 功能 |
| --- | --- |
| [greeting.sh](exp2/greeting.sh) | 按当前小时输出英文问候；可选 `00`–`23` 小时参数用于验证时段边界 |
| [compare.sh](exp2/compare.sh) | 从标准输入读取两个整数，判断大于、小于或等于 |
| [smallest.sh](exp2/smallest.sh) | 用数组、`for` 循环和数值比较求一组整数的最小值 |
| [count_executable.sh](exp2/count_executable.sh) | 用文件测试和数组统计当前目录下的可执行普通文件 |
| [is_prime.sh](exp2/is_prime.sh) | 用函数返回状态和试除法判断素数 |

在 Linux 中可先执行 `chmod +x exp2/*.sh`，再按实验报告中的示例运行。

## 实测记录

- [exp2_tests.txt](evidence/exp2_tests.txt)：五个脚本的语法检查、正常输入、边界值、非法输入和退出状态回归测试。
- [evidence/screenshots](evidence/screenshots/) 中属于本实验的截图：
  - [变量作用域](evidence/screenshots/11_exp2_variables_final.png)
  - [引号、通配符与命令替换](evidence/screenshots/12_exp2_quotes_final.png)
  - [分时段问候](evidence/screenshots/13_exp2_greeting_final.png)
  - [整数比较](evidence/screenshots/14_exp2_compare_final.png)
  - [数组最小值](evidence/screenshots/15_exp2_smallest_final.png)
  - [可执行文件计数](evidence/screenshots/16_exp2_count_final.png)
  - [素数判断](evidence/screenshots/17_exp2_prime_final.png)

本次提交仅包含实验二的报告、源码、截图与测试记录。
