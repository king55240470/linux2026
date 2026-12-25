# Linux 实验报告

## 一、基本信息

| 项目 | 内容 |
| --- | --- |
| 实验名称 | Experiment 2：Shell 程序设计实验 |
| 学号 | B24040627 |
| 实验日期 | 2026/11/11 |
| 实验环境 | Ubuntu 26.04.1 LTS |
| 指导教师 | 王磊 |

---

## 二、实验目的

1. 进一步巩固 shell 程序设计语言基本语法；
2. 加深对所学知识的理解。

---

## 三、实验要求

- 掌握局部变量和环境变量的定义与使用；
- 掌握单引号、双引号、反引号及转义符的作用；
- 掌握 shell 控制语句（if/elif/else、for、while、case、test）；
- 掌握 shell 函数的定义与调用。

---

## 四、实验步骤与结果

### 4.1 局部变量和环境变量（Local & Environment Variables）

**命令运行结果**：

![image-20261111160647965](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111160647965.png)

---

### 4.2 引号的作用（The Role of Quotation Marks）

**命令运行结果**：

![image-20261111160828726](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111160828726.png)

---

### 4.3 控制语句（Control Statements）

#### （1）判断上午、下午还是晚上

**命令运行结果**：

![image-20261111161643643](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111161643643.png)

#### （2）输入两个数，比较大小并输出结果

**命令运行结果**：

![image-20261111161812087](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111161812087.png)

#### （3）从若干数中寻找最小值

**命令运行结果**：

![image-20261111161919428](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111161919428.png)

#### （4）计算当前目录下可执行文件的个数

**命令运行结果**：

!![image-20261111162056732](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111162056732.png)

---

### 4.4 函数（Function）

**命令运行结果**：

![image-20261111162419632](C:/Users/agdz/AppData/Roaming/Typora/typora-user-images/image-20261111162419632.png)

---

## 五、实验总结

- `date +%H` 取得的小时为两位数，case 分支需按两位数模式匹配；
- `expr` 运算符两侧必须有空格；
- 双引号会解析变量，单引号保持字面值，反引号执行命令并返回结果。

---
