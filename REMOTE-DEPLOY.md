# 🔧 远程部署步骤

## 📋 服务器信息

- **IP**: 42.194.132.248
- **用户名**: ubuntu
- **密码**: u_/nNK?k;Yt3@!j6

---

## 🚀 快速部署（3 步）

### 步骤 1：连接服务器

**Windows (PowerShell)**:
```powershell
ssh ubuntu@42.194.132.248
```

**Mac/Linux**:
```bash
ssh ubuntu@42.194.132.248
```

输入密码：`u_/nNK?k;Yt3@!j6`

> 💡 密码输入时不显示，正常输入后回车即可。

---

### 步骤 2：上传代码

**方式 A：使用 Git（推荐）**

如果你有 Git 仓库：
```bash
cd /var/www
sudo mkdir -p ad-crm
sudo chown ubuntu:ubuntu ad-crm
cd ad-crm
git clone <你的仓库地址> .
```

**方式 B：本地打包上传**

在本地电脑：
```bash
# 压缩项目
cd ad-crm-system
tar -czf ad-crm.tar.gz .

# 上传到服务器
scp ad-crm.tar.gz ubuntu@42.194.132.248:~/
```

在服务器：
```bash
cd /var/www
sudo mkdir -p ad-crm
sudo chown ubuntu:ubuntu ad-crm
cd ad-crm
tar -xzf ~/ad-crm.tar.gz --strip-components=1
```

---

### 步骤 3：执行部署脚本

```bash
# 进入项目目录
cd /var/www/ad-crm

# 给脚本执行权限
chmod +x deploy-ubuntu.sh

# 执行部署
./deploy-ubuntu.sh
```

等待约 2-5 分钟，看到 `✅ 部署完成！` 即可。

---

## 🌐 访问系统

部署完成后，浏览器访问：

```
http://42.194.132.248:8000

默认管理员：
用户名：admin
密码：admin123
```

⚠️ **请立即修改默认密码！**

---

## 📊 验证部署

```bash
# 查看服务状态
docker-compose ps

# 应该看到 4 个服务都是 Up 状态：
# ad-crm-client    Up
# ad-crm-server    Up
# ad-crm-mysql     Up
# ad-crm-nginx     Up

# 查看日志
docker-compose logs -f server
docker-compose logs -f client

# 测试后端 API
curl http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'
```

---

## 🔒 安全建议

### 1. 修改默认密码

登录后立即修改：
```bash
passwd
```

### 2. 配置 SSH 密钥（推荐）

```bash
# 生成密钥
ssh-keygen -t ed25519

# 上传公钥到服务器
ssh-copy-id ubuntu@42.194.132.248

# 禁用密码登录（谨慎操作）
sudo nano /etc/ssh/sshd_config
# 设置：PasswordAuthentication no
sudo systemctl restart sshd
```

### 3. 配置防火墙

```bash
# 启用 UFW
sudo ufw enable

# 只开放必要端口
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp

# 查看状态
sudo ufw status
```

---

## ❓ 常见问题

### 1. SSH 连接失败

```bash
# 检查网络
ping 42.194.132.248

# 检查 SSH 服务
sudo systemctl status sshd
```

### 2. 端口无法访问

检查安全组/防火墙：
- 阿里云：控制台 → 安全组 → 添加入站规则
- 腾讯云：控制台 → 防火墙 → 开放端口

需要开放的端口：
- 8000（前端）
- 3000（后端 API）
- 80（Nginx）
- 443（HTTPS）

### 3. Docker 权限问题

```bash
# 将用户加入 docker 组
sudo usermod -aG docker $USER

# 重新登录或执行
newgrp docker
```

---

## 📞 需要帮助？

把错误信息发给萧何，他会帮你解决！

---

*最后更新：2026-04-18*
