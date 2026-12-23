# MySQL 服务器配置与验证

> 姓名：李昊达　学号：B24040216　环境：Ubuntu 24.04 LTS（主机名 ubuntu，用户 lhd，IP 192.168.30.128）/ MySQL 8.0.46

## 一、任务目标

在 Ubuntu 虚拟机中安装 MySQL 8.0 数据库服务，完成服务启动、数据库与普通用户创建、权限分配和远程访问配置，并用命令行客户端验证本机登录、TCP 远程连接与错误密码拒绝。

## 二、安装与启动

```bash
sudo apt update
sudo apt install -y mysql-server
mysql --version
sudo systemctl enable --now mysql
systemctl is-active mysql
systemctl status mysql --no-pager | head -n 4
sudo ss -tlnp | grep 3306
```

- `mysql --version` 输出：`mysql  Ver 8.0.46-0ubuntu0.24.04.6 for Linux on x86_64 ((Ubuntu))`
- `systemctl is-active mysql` 返回 `active`；
- `ss` 显示 `mysqld` 同时监听 `0.0.0.0:3306`（修改配置后）和本机管理端口 `127.0.0.1:33060`。

## 三、创建数据库与用户

使用 root 通过 `auth_socket` 登录后执行建库、建用户和授权：

```sql
CREATE DATABASE linux2026 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

CREATE USER 'lihaoda'@'localhost' IDENTIFIED BY 'Lihaoda@0216';
GRANT ALL PRIVILEGES ON linux2026.* TO 'lihaoda'@'localhost';

CREATE USER 'lihaoda'@'%' IDENTIFIED BY 'Lihaoda@0216';
GRANT ALL PRIVILEGES ON linux2026.* TO 'lihaoda'@'%';
FLUSH PRIVILEGES;

USE linux2026;
CREATE TABLE students (
  id    INT PRIMARY KEY AUTO_INCREMENT,
  sno   VARCHAR(20) NOT NULL UNIQUE,
  name  VARCHAR(20) NOT NULL,
  major VARCHAR(40) NOT NULL
) ENGINE=InnoDB;
INSERT INTO students (sno, name, major) VALUES
  ('B24040216', '李昊达', '计算机科学与技术'),
  ('B24040217', '王小明', '软件工程');
```

为方便客户端连接，在 `lhd` 家目录创建了权限为 `600` 的 `~/.my.cnf`：

```ini
[client]
user=lihaoda
password=Lihaoda@0216
database=linux2026
```

配置完成后用以下命令检查表结构、数据、用户插件与授权（`DESCRIBE` 与 `SELECT` 的输出见图 2）：

```bash
mysql -e "DESCRIBE students;"
mysql -e "SELECT id, sno, name, major FROM students;"
sudo mysql -e "SELECT user, host, plugin FROM mysql.user WHERE user='lihaoda';"
sudo mysql -e "SHOW GRANTS FOR 'lihaoda'@'%';"
```

- `DESCRIBE students` 显示 4 个字段：`id int PRI auto_increment`、`sno varchar(20) UNI`、`name varchar(20)`、`major varchar(40)`；
- `SELECT` 返回 2 条记录：`B24040216 李昊达 计算机科学与技术`、`B24040217 王小明 软件工程`；
- `mysql.user` 中 `lihaoda` 有 `%` 与 `localhost` 两条，认证插件均为 `caching_sha2_password`；
- `SHOW GRANTS FOR 'lihaoda'@'%'` 返回 `GRANT ALL PRIVILEGES ON linux2026.* TO lihaoda@%`。

## 四、开启远程访问

修改 `/etc/mysql/mysql.conf.d/mysqld.cnf` 第 31 行，把监听地址由 `127.0.0.1` 改为 `0.0.0.0`：

```ini
bind-address = 0.0.0.0
```

然后重启服务并放行防火墙：

```bash
sudo systemctl restart mysql
sudo ufw allow 3306/tcp
grep -n '^bind-address' /etc/mysql/mysql.conf.d/mysqld.cnf
```

`grep` 输出 `31:bind-address = 0.0.0.0`，`ss` 中 3306 端口从 `127.0.0.1` 变为 `0.0.0.0`。

## 五、本机用户登录验证

```bash
mysql -u lihaoda -D linux2026 -e "SELECT USER(), CURRENT_USER(), VERSION();"
mysql -e "SELECT DATABASE() AS db, USER() AS who;"
mysql -u lihaoda -D linux2026 -pwrong-pass -e "SELECT 1;"
```

- 正确账号返回 `USER()=lihaoda@localhost`、`CURRENT_USER()=lihaoda@localhost`、`VERSION()=8.0.46-0ubuntu0.24.04.6`；
- 默认库为 `linux2026`；
- 故意使用错误密码时返回 `ERROR 1045 (28000): Access denied for user 'lihaoda'@'localhost' (using password: YES)`，说明认证已生效。

## 六、远程连接验证

在虚拟机终端里通过以太网地址 `192.168.30.128` 走 TCP 连接（与从 Windows 宿主机远程连接等价），结果见图 4：

```bash
mysql -h 192.168.30.128 -P 3306 -u lihaoda -e "SELECT COUNT(*) AS total FROM students;"
mysql -h 192.168.30.128 -P 3306 -u lihaoda -e "SELECT sno, name FROM students WHERE sno='B24040216';"
sudo ss -tlnp | grep 3306
```

- 查询返回 `total = 2`，说明 `lihaoda@%` 的远程授权与 `bind-address = 0.0.0.0` 生效；
- 指定学号查询返回 `B24040216 | 李昊达`；
- `ss` 确认 `mysqld` 监听在 `0.0.0.0:3306`。

## 七、图形化客户端 DBeaver（可选）

在 Windows 主机安装 DBeaver Community 后，新建 MySQL 连接并按下表填写参数，点击 **Test Connection** 即可连接（首次会提示下载 MySQL 8+ 驱动）：

| 参数 | 值 |
| --- | --- |
| 主机 Host | 192.168.30.128 |
| 端口 Port | 3306 |
| 数据库 Database | linux2026 |
| 用户名 Username | lihaoda |
| 密码 Password | Lihaoda@0216 |

## 八、运行截图

![安装与启动](images/01-安装与启动.png)

![创建数据库与用户](images/02-创建数据库与用户.png)

![用户登录验证](images/03-用户登录验证.png)

![远程连接验证](images/04-远程连接验证.png)

> 以上截图均在 Ubuntu 24.04 LTS 虚拟机桌面中实际执行命令后截取；同目录的 `selftest.sh` 可在虚拟机里一键复测。
