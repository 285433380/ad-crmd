#!/bin/bash

# ============================================
# 广告 CRM 系统 - 服务器部署脚本
# 服务器：42.194.132.248
# 系统：Ubuntu 22.04
# ============================================

set -e

echo "========================================"
echo "🚀 广告 CRM 系统部署"
echo "服务器：42.194.132.248"
echo "========================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 1. 更新系统
echo -e "${YELLOW}[1/8] 更新系统...${NC}"
sudo apt-get update -y
sudo apt-get upgrade -y
echo -e "${GREEN}✓ 系统更新完成${NC}"

# 2. 安装 Docker
echo -e "${YELLOW}[2/8] 安装 Docker...${NC}"
if ! command -v docker &> /dev/null; then
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    sudo systemctl enable docker
    sudo systemctl start docker
    sudo usermod -aG docker $USER
    echo -e "${GREEN}✓ Docker 安装完成${NC}"
else
    echo -e "${GREEN}✓ Docker 已安装${NC}"
fi

# 3. 安装 Docker Compose
echo -e "${YELLOW}[3/8] 安装 Docker Compose...${NC}"
if ! command -v docker-compose &> /dev/null; then
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    echo -e "${GREEN}✓ Docker Compose 安装完成${NC}"
else
    echo -e "${GREEN}✓ Docker Compose 已安装${NC}"
fi

# 4. 创建项目目录
echo -e "${YELLOW}[4/8] 创建项目目录...${NC}"
sudo mkdir -p /var/www/ad-crm
sudo chown $USER:$USER /var/www/ad-crm
cd /var/www/ad-crm
echo -e "${GREEN}✓ 目录创建完成：/var/www/ad-crm${NC}"

# 5. 创建配置文件
echo -e "${YELLOW}[5/8] 创建配置文件...${NC}"

# .env 文件
cat > .env << EOF
# 数据库配置
DB_PASSWORD=AdCrm_$(openssl rand -hex 8)
DATABASE_URL=mysql://root:${DB_PASSWORD}@mysql:3306/ad_crm

# JWT 配置
JWT_SECRET=$(openssl rand -hex 32)
JWT_EXPIRES_IN=7d

# 应用配置
NODE_ENV=production
PORT=3000
FRONTEND_URL=http://42.194.132.248:8000
EOF

echo -e "${GREEN}✓ 配置文件创建完成${NC}"
echo -e "${YELLOW}  数据库密码：${DB_PASSWORD}${NC}"

# 6. 创建 docker-compose.yml
echo -e "${YELLOW}[6/8] 创建 Docker Compose 配置...${NC}"

cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  mysql:
    image: mysql:8.0
    container_name: ad-crm-mysql
    environment:
      MYSQL_ROOT_PASSWORD: ${DB_PASSWORD}
      MYSQL_DATABASE: ad_crm
      MYSQL_CHARSET: utf8mb4
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql
      - ./database/schema.sql:/docker-entrypoint-initdb.d/01-schema.sql
    networks:
      - ad-crm-network
    restart: always

  server:
    build:
      context: ./server
      dockerfile: Dockerfile
    container_name: ad-crm-server
    environment:
      NODE_ENV: production
      PORT: 3000
      DATABASE_URL: ${DATABASE_URL}
      JWT_SECRET: ${JWT_SECRET}
      FRONTEND_URL: ${FRONTEND_URL}
    ports:
      - "3000:3000"
    depends_on:
      - mysql
    networks:
      - ad-crm-network
    restart: always

  client:
    build:
      context: ./client
      dockerfile: Dockerfile
    container_name: ad-crm-client
    ports:
      - "8000:80"
    depends_on:
      - server
    networks:
      - ad-crm-network
    restart: always

  nginx:
    image: nginx:alpine
    container_name: ad-crm-nginx
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./nginx.conf:/etc/nginx/nginx.conf:ro
    depends_on:
      - client
    networks:
      - ad-crm-network
    restart: always

volumes:
  mysql_data:

networks:
  ad-crm-network:
    driver: bridge
EOF

echo -e "${GREEN}✓ Docker Compose 配置完成${NC}"

# 7. 配置防火墙
echo -e "${YELLOW}[7/8] 配置防火墙...${NC}"
if command -v ufw &> /dev/null; then
    sudo ufw allow 22/tcp
    sudo ufw allow 80/tcp
    sudo ufw allow 443/tcp
    sudo ufw allow 3000/tcp
    sudo ufw allow 8000/tcp
    echo -e "${GREEN}✓ 防火墙配置完成${NC}"
else
    echo -e "${YELLOW}⚠ UFW 未安装，跳过防火墙配置${NC}"
fi

# 8. 启动服务
echo -e "${YELLOW}[8/8] 启动服务...${NC}"
docker-compose up -d

echo ""
echo "⏳ 等待服务启动（约 30 秒）..."
sleep 30

# 查看状态
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✅ 部署完成！${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "📊 服务状态:"
docker-compose ps
echo ""
echo "🌐 访问地址:"
echo "  前端：http://42.194.132.248:8000"
echo "  后端：http://42.194.132.248:3000"
echo ""
echo "🔐 默认管理员账号:"
echo "  用户名：admin"
echo "  密码：admin123"
echo ""
echo "⚠️  重要提示:"
echo "  1. 请立即修改默认密码！"
echo "  2. 数据库密码已保存在 .env 文件中"
echo "  3. 建议配置 HTTPS（需要域名）"
echo ""
echo "📝 常用命令:"
echo "  查看日志：docker-compose logs -f"
echo "  重启服务：docker-compose restart"
echo "  停止服务：docker-compose down"
echo ""
