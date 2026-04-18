#!/bin/bash

# ============================================
# 广告 CRM 系统 - 一键部署脚本
# Ubuntu 22.04 LTS
# ============================================

set -e

echo "🚀 开始部署广告 CRM 系统..."

# 1. 更新系统
echo "📦 更新系统..."
apt-get update -y

# 2. 安装 Docker
echo "🐳 安装 Docker..."
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
systemctl enable docker
systemctl start docker

# 3. 安装 Docker Compose
echo "📋 安装 Docker Compose..."
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# 4. 创建 .env 文件
echo "⚙️  创建配置文件..."
cat > .env << EOF
DB_PASSWORD=AdCrm2024!
JWT_SECRET=$(openssl rand -hex 32)
EOF

# 5. 创建 SSL 目录
mkdir -p ssl

# 6. 启动服务
echo "🎯 启动服务..."
docker-compose up -d

# 7. 等待服务启动
echo "⏳ 等待服务启动..."
sleep 30

# 8. 查看状态
echo "✅ 部署完成！"
echo ""
echo "📊 服务状态:"
docker-compose ps
echo ""
echo "🌐 访问地址:"
echo "  前端：http://$(hostname -I | awk '{print $1}'):8000"
echo "  后端：http://$(hostname -I | awk '{print $1}'):3000"
echo ""
echo "🔐 默认管理员账号:"
echo "  用户名：admin"
echo "  密码：admin123"
echo ""
echo "⚠️  请修改默认密码！"
