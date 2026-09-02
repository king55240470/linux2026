# Linux 课程首次作业完成清单

> 姓名：冯云轩
> 学号：q24010110
> 日期：2026年9月2日
> 班级：贝尔英才学院 2024届
> 课程：Linux 系统与应用

---

## 一、完成情况

### 1. Linux 环境搭建
- [x] 使用 WSL 2 安装 Ubuntu-24.04
- [x] 确认环境正常运行
- [x] 配置 apt 国内镜像源（清华源）

### 2. SSH 远程连接配置
- [x] 在 Ubuntu 中安装 openssh-server
- [x] 启动 ssh 服务
- [x] 使用 Windows 自带 ssh 客户端成功连接到 Ubuntu
- [x] 验证 SSH 连接正常

### 3. 开发工具安装
- [x] 安装 Visual Studio Code
- [x] 安装 Markdown Preview Enhanced 插件

### 4. Git 与课程仓库
- [x] 访问课程仓库：https://github.com/king55240470/linux2026.git
- [x] Fork 到自己的 GitHub 仓库
- [x] 完成本地克隆

---

## 二、遇到的问题与解决

| 问题 | 解决方式 |
|------|---------|
| WSL 启动失败 | 执行 `wsl --update` 更新后再启动 |
| apt update 慢 | 换成清华源 |
| ssh: connect refused | 先 `sudo service ssh start` |
| GitHub 连接失败（hosts 文件被代理修改） | 删除 Steam++ 添加的 `127.0.0.1 github.com` 规则，关闭代理 |

---

## 三、思考与总结

本次作业没有采用虚拟机方案，而是使用 WSL 完成。

**为什么用 WSL 而不用 VMware？**
- 机器配置：RTX 4060 + 8GB 显存，跑 WSL 资源占用更小
- 前期深度学习项目已经在 WSL 中配置好了 CUDA 环境
- 用 ssh 连接 WSL 和连接虚拟机体验一致

**AI 智能体使用体会**
- 完成得怎么样？非常流畅，将多个分散的任务整合成了清晰的步骤
- 拓展了哪些能力边界？理解了 WSL 可以作为完整的 Linux 开发环境使用，学会了排查网络问题（hosts 文件、代理、DNS）
- 还能怎么用？后续学习 Shell 编程、网络配置、Git 协作时继续辅助

---

## 四、附件
- GitHub 仓库地址：https://github.com/cloud-xuan/linux2026
- 本作业清单文件：README.md
