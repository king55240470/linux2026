# 这是我的第四次作业
---
这次的作业是搭建一个mysql数据库服务器（由于自己的设备是arch可能与老师给的教程有所出入）：
1. 切换管理员
2. 安装数据库软件
3. 启动并查看状态
4. 进入mysql客户端创建数据库、创建专用用户、配置权限并退出终端
5. 安装数据库管理软件
---
具体代码为：

```bash
pacman -S mariadb
mariadb-install-db --user=mysql --basedir=/usr --datadir=/var/lib/mysql
systemctl enable --now mariadb
systemctl status mariadb

mysql

CREATE DATABASE mydb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'myuser'@'localhost' IDENTIFIED BY '111111';
GRANT ALL PRIVILEGES ON mydb.* TO 'myuser'@'localhost';
FLUSH PRIVILEGES;
SHOW DATABASES;
exit

pacman -S dbeaver

dbeaver &

```

---
效果图为：
![alt text](./pic.png)