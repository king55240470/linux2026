markdown
# Linux课程首次作业完成情况清单

**学号**：B24040517 
**姓名**：阳豪杰
**日期**：2026-09-06  

---

## 1. GitHub仓库操作
- [x] 注册GitHub账号
- [x] Fork课程仓库 `king55240470/linux2026`
- [x] 本地克隆自己的fork仓库
- [x] 创建个人目录 `B24040517-阳豪杰`
- [x] 编辑并提交此Markdown作业清单
- [ ] 已发起Pull Request（需等待老师合并）

## 2. 虚拟机环境
- [x] 安装VMware Workstation（或对应虚拟化软件）
- [x] 创建虚拟机并安装Ubuntu 20.04.4 LTS
- [x] 虚拟机能够正常启动并联网（IP: 192.168.238.128）
- [x] 虚拟机系统信息确认无误

## 3. SSH连接配置
- [x] 安装openssh-server服务
- [x] 确认SSH服务运行中（`sudo systemctl status ssh` 显示 active）
- [x] 防火墙已关闭或放行22端口（`ufw status` 显示 inactive）
- [x] 本地环回测试通过（`ssh localhost` 成功登录）
- [ ] 使用宿主机（PuTTY/终端）远程连接 `192.168.238.128` 测试通过

## 4. VS Code与Markdown
- [x] 宿主机安装VS Code
- [x] 安装Markdown Preview Enhanced插件
- [x] 使用Markdown语法编写此清单
- [x] 预览效果正常

## 5. 智能体使用体验（课程推荐实践）
- **使用的智能体**：DeepSeek（或你实际使用的）
- **辅助情况**：在SSH配置排错、Git命令使用、Markdown语法等方面提供了详细指导。
- **能力拓展**：帮助理解了Linux服务管理（systemctl）和SSH认证机制，拓宽了排查网络/服务问题的思路。
- **后续计划**：尝试用智能体辅助编写Linux自动化脚本。

## 6. 遇到的问题与解决方案
| 问题 | 解决方案 |
| :--- | :--- |
| 执行 `sudo systemctl status ssh` 提示 `Unit not found` | 通过 `sudo apt install openssh-server` 安装SSH服务 |
| SSH首次连接提示 `Host key verification failed` | 输入完整 `yes` 确认，或执行 `ssh-keygen -R localhost` 清除旧记录 |
| 克隆仓库时可能遇到权限认证问题 | 后续使用GitHub Personal Access Token (classic) 代替密码推送 |
