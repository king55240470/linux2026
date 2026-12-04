# 第 3 次系统搭建：mysql 服务器

## 步骤

1. 安装

   ```bash
   sudo apt-get install -y mysql-server
   sudo systemctl enable --now mysql
   systemctl status mysql --no-pager
   ```

   版本 8.4.13。Ubuntu 下 root 默认用 `auth_socket` 认证，本地 `sudo mysql` 免密进入。

2. 建库、建用户、授权

   ```sql
   sudo mysql
   CREATE DATABASE mydb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   CREATE USER 'myuser'@'localhost' IDENTIFIED BY '111111';
   GRANT ALL PRIVILEGES ON mydb.* TO 'myuser'@'localhost';
   FLUSH PRIVILEGES;
   SHOW DATABASES;
   ```

3. 用新用户登录并验证权限

   ```bash
   mysql -u myuser -p111111
   ```

   ```sql
   USE mydb;
   CREATE TABLE student(id INT PRIMARY KEY, name VARCHAR(20));
   INSERT INTO student VALUES(1,'guoyuxuan');
   SELECT * FROM student;
   ```

   myuser 只被授予 mydb 库的权限，所以 `SHOW DATABASES` 里只能看到
   information_schema、mydb、performance_schema，看不到 mysql、sys 两个系统库。

## 截图

| 文件 | 内容 |
|---|---|
| 图3-1_安装mysql-server.png | apt 安装过程 |
| 图3-2_服务运行状态.png | active (running)，Server is operational |
| 图3-3_创建数据库与用户.png | sudo mysql 进入，建库 mydb、建用户 myuser、授权 |
| 图3-4_查看数据库列表.png | root 视角下 SHOW DATABASES 的 5 个库 |
| 图3-5_myuser登录并建表.png | 用 myuser 登录，只能看到 3 个库，建表插数据 |
| 图3-6_查询表中数据.png | SELECT 结果 |

## 说明
PPT 里第 5 步装 dbeaver-ce 图形客户端，需要 snap 且体积较大，这里用 mysql 命令行
客户端完成同样的建库、授权、查询验证。若要用图形界面，装完 dbeaver 后新建连接，
主机 localhost、端口 3306、用户 myuser、密码 111111 即可。

## 补充：开机自启
安装时 `systemctl enable --now mysql` 是为了当场启动服务，实验结束后已执行
`sudo systemctl disable mysql`。平时不占内存和启动时间，需要用数据库时
`sudo systemctl start mysql` 启动，`sudo systemctl stop mysql` 关闭。
