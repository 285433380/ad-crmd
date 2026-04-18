# 🚀 服务器部署指南

## 📋 前提条件

- 服务器：Ubuntu 22.04 LTS
- SSH 访问权限
- 域名（可选，用于 HTTPS）

---

## 🔧 步骤 1：连接服务器

```bash
# Windows (PowerShell)
ssh root@你的服务器 IP

# Mac/Linux
ssh root@你的服务器 IP
```

输入密码后登录。

---

## 📦 步骤 2：上传代码

### 方式 A：使用 Git（推荐）

```bash
# 在服务器上
cd /var/www
git clone <你的 Git 仓库地址> ad-crm
cd ad-crm
```

### 方式 B：使用 SCP

```bash
# 在本地电脑上
scp -r ad-crm-system root@你的服务器 IP:/var/www/ad-crm
```

---

## 🐳 步骤 3：一键部署

```bash
# 进入项目目录
cd /var/www/ad-crm

# 执行部署脚本
chmod +x deploy.sh
./deploy.sh
```

等待约 5 分钟，看到 `✅ 部署完成！` 即可。

---

## 🌐 步骤 4：访问系统

```
前端地址：http://你的服务器 IP:8000
后端地址：http://你的服务器 IP:3000

默认管理员：
用户名：admin
密码：admin123
```

⚠️ **请立即修改默认密码！**

---

## 🔒 步骤 5：配置 HTTPS（可选）

如果有域名：

```bash
# 安装 Certbot
apt-get update
apt-get install -y certbot python3-certbot-nginx

# 获取证书
certbot --nginx -d your-domain.com

# 自动续期
certbot renew --dry-run
```

---

## 📊 常用命令

```bash
# 查看服务状态
docker-compose ps

# 查看日志
docker-compose logs -f server
docker-compose logs -f client

# 重启服务
docker-compose restart

# 停止服务
docker-compose down

# 更新代码
git pull
docker-compose restart
```

---

## ❓ 常见问题

### 1. 端口被占用
```bash
# 查看端口占用
netstat -tlnp | grep 3000

# 修改 docker-compose.yml 中的端口映射
```

### 2. 数据库连接失败
```bash
# 检查 MySQL 是否启动
docker-compose ps mysql

# 查看数据库日志
docker-compose logs mysql
```

### 3. 无法访问
- 检查防火墙：`ufw status`
- 开放端口：`ufw allow 8000`

---

## 📞 需要帮助？

把错误信息发给萧何，他会帮你解决！
