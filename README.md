# 广告 CRM 系统 - 项目结构

```
ad-crm-system/
├── client/                 # 前端 (Ant Design Pro + React)
│   ├── src/
│   │   ├── pages/         # 页面
│   │   │   ├── Dashboard/ # 工作台
│   │   │   ├── LandingPage/ # 落地页管理
│   │   │   ├── Customer/  # 客户管理
│   │   │   └── Analysis/  # 数据分析
│   │   ├── components/    # 组件
│   │   ├── services/      # API 服务
│   │   └── utils/         # 工具函数
│   ├── package.json
│   └── config/
│
├── server/                # 后端 (NestJS + MySQL)
│   ├── src/
│   │   ├── modules/       # 模块
│   │   │   ├── auth/      # 认证
│   │   │   ├── user/      # 用户
│   │   │   ├── landing-page/ # 落地页
│   │   │   ├── customer/  # 客户
│   │   │   └── analysis/  # 分析
│   │   ├── common/        # 公共
│   │   └── config/        # 配置
│   ├── package.json
│   └── prisma/            # 数据库
│       └── schema.prisma  # 数据模型
│
├── docker-compose.yml     # Docker 配置
├── Dockerfile
├── nginx.conf
├── deploy.sh             # 部署脚本
└── README.md

```
