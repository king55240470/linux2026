# 3. mysql-server（MySQL 数据库服务器）

目标：安装 MySQL 并创建数据库、用户与授权。

## 步骤

```bash
# 1. 切换到管理员
sudo su root

# 2. 安装 mysql-server
apt install mysql-server -y

# 3. 查看服务状态
systemctl status mysql

# 4. 进入 mysql 客户端
mysql
```

在 mysql 提示符下执行：

```sql
CREATE DATABASE mydb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'myuser'@'localhost' IDENTIFIED BY '111111';
GRANT ALL PRIVILEGES ON mydb.* TO 'myuser'@'localhost';
FLUSH PRIVILEGES;
SHOW DATABASES;
exit;
```

```bash
# 5. 安装图形化客户端（可选）
snap install dbeaver-ce --classic
# 也可在 Windows 安装 DBeaver 连接（需要配置 bind-address 和防火墙）
```

使用 `myuser` / `111111` 连接 `localhost`，可以看到 `mydb` 数据库，验证用户和授权生效。

本机实际安装版本为 MySQL 8.4.13；除 `myuser@localhost` 外，还创建了 `myuser@'%'`，并将 `bind-address` 与 `mysqlx-bind-address` 设为 `0.0.0.0`，以允许 Windows 端的客户端连接。

## 远程访问（可选）

若希望 Windows 上的客户端直接连接：

```bash
# /etc/mysql/mysql.conf.d/mysqld.cnf 中
# bind-address = 0.0.0.0

systemctl restart mysql
# 创建允许远程登录的用户
# CREATE USER 'myuser'@'%' IDENTIFIED BY '111111';
# GRANT ALL PRIVILEGES ON mydb.* TO 'myuser'@'%';
# FLUSH PRIVILEGES;
# 并开放 3306 端口：sudo ufw allow 3306
```

## 验证

- `systemctl status mysql` 显示运行中；
- `mysql -u myuser -p111111 -D mydb -e "SELECT VERSION(), CURRENT_USER(); SHOW DATABASES;"` 能看到版本、`myuser@localhost` 和 `mydb`；
- `SELECT user,host FROM mysql.user;` 能看到 `myuser@localhost` 与 `myuser@%`；
- 本机实际验证：从 Windows 使用 Python 的 PyMySQL 以 `myuser` 连接 3306 端口，查询返回 `8.4.13-0ubuntu0.26.04.1`、`myuser@%`、`mydb`。
