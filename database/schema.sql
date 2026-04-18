-- ============================================
-- 广告 CRM 系统 - 数据库设计
-- MySQL 8.0+
-- ============================================

-- 1. 用户表
CREATE TABLE `users` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '密码 (bcrypt)',
  `email` VARCHAR(100) COMMENT '邮箱',
  `phone` VARCHAR(20) COMMENT '手机号',
  `avatar` VARCHAR(255) COMMENT '头像 URL',
  `role` ENUM('admin', 'manager', 'operator') DEFAULT 'operator' COMMENT '角色',
  `status` TINYINT DEFAULT 1 COMMENT '状态 1=启用 0=禁用',
  `last_login_at` DATETIME COMMENT '最后登录时间',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_username` (`username`),
  INDEX `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 2. 角色表
CREATE TABLE `roles` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL UNIQUE COMMENT '角色名称',
  `description` VARCHAR(255) COMMENT '描述',
  `permissions` JSON COMMENT '权限配置',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 3. 广告落地页表
CREATE TABLE `landing_pages` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `page_id` VARCHAR(50) NOT NULL UNIQUE COMMENT '页面 ID',
  `name` VARCHAR(100) NOT NULL COMMENT '页面名称',
  `title` VARCHAR(200) COMMENT '页面标题',
  `category` VARCHAR(50) COMMENT '分类 宠物/教育/电商/...',
  `price` DECIMAL(10,2) DEFAULT 0.00 COMMENT '价格',
  `platform` VARCHAR(50) COMMENT '平台 抖音/快手/小红书/...',
  `thumbnail` VARCHAR(500) COMMENT '缩略图 URL',
  `images` JSON COMMENT '图片列表',
  `content` TEXT COMMENT '页面内容',
  `status` TINYINT DEFAULT 1 COMMENT '状态 1=启用 0=禁用',
  `view_count` INT DEFAULT 0 COMMENT '浏览次数',
  `copy_count` INT DEFAULT 0 COMMENT '复制次数',
  `created_by` BIGINT UNSIGNED COMMENT '创建人',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_category` (`category`),
  INDEX `idx_platform` (`platform`),
  INDEX `idx_status` (`status`),
  INDEX `idx_price` (`price`),
  FOREIGN KEY (`created_by`) REFERENCES `users`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='广告落地页表';

-- 4. 客户表
CREATE TABLE `customers` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `customer_id` VARCHAR(50) NOT NULL UNIQUE COMMENT '客户 ID',
  `name` VARCHAR(100) COMMENT '姓名',
  `phone` VARCHAR(20) COMMENT '手机号',
  `wechat` VARCHAR(100) COMMENT '微信号',
  `source` VARCHAR(50) COMMENT '来源 抖音/快手/小红书/...',
  `channel` VARCHAR(50) COMMENT '渠道',
  `status` ENUM('new', 'contacted', 'interested', 'converted', 'lost') DEFAULT 'new' COMMENT '状态',
  `owner_id` BIGINT UNSIGNED COMMENT '负责人',
  `tags` JSON COMMENT '标签',
  `notes` TEXT COMMENT '备注',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_phone` (`phone`),
  INDEX `idx_source` (`source`),
  INDEX `idx_status` (`status`),
  INDEX `idx_owner` (`owner_id`),
  FOREIGN KEY (`owner_id`) REFERENCES `users`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户表';

-- 5. 客户跟进记录表
CREATE TABLE `customer_followups` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `customer_id` BIGINT UNSIGNED NOT NULL COMMENT '客户 ID',
  `user_id` BIGINT UNSIGNED NOT NULL COMMENT '跟进人',
  `type` ENUM('call', 'wechat', 'sms', 'meeting', 'other') COMMENT '类型',
  `content` TEXT NOT NULL COMMENT '跟进内容',
  `next_followup_at` DATETIME COMMENT '下次跟进时间',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_customer` (`customer_id`),
  INDEX `idx_user` (`user_id`),
  FOREIGN KEY (`customer_id`) REFERENCES `customers`(`id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='客户跟进记录表';

-- 6. 数据统计表（日汇总）
CREATE TABLE `daily_stats` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `stat_date` DATE NOT NULL COMMENT '统计日期',
  `page_views` INT DEFAULT 0 COMMENT '页面浏览量',
  `new_customers` INT DEFAULT 0 COMMENT '新增客户',
  `converted_customers` INT DEFAULT 0 COMMENT '成交客户',
  `revenue` DECIMAL(12,2) DEFAULT 0.00 COMMENT '收入',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_date` (`stat_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='每日统计表';

-- 7. 操作日志表
CREATE TABLE `operation_logs` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT UNSIGNED COMMENT '操作人',
  `module` VARCHAR(50) COMMENT '模块',
  `action` VARCHAR(50) COMMENT '操作',
  `details` JSON COMMENT '详情',
  `ip` VARCHAR(50) COMMENT 'IP 地址',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX `idx_user` (`user_id`),
  INDEX `idx_created` (`created_at`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志表';

-- ============================================
-- 初始数据
-- ============================================

-- 默认管理员账号 (密码：admin123)
INSERT INTO `users` (`username`, `password`, `email`, `role`, `status`) 
VALUES ('admin', '$2b$10$rQZ9vXJXL5K5Z5Z5Z5Z5Z.5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5Z5', 'admin@example.com', 'admin', 1);

-- 角色数据
INSERT INTO `roles` (`name`, `description`, `permissions`) VALUES
('admin', '超级管理员', '{"all": true}'),
('manager', '经理', '{"landing_page": ["read", "write", "delete"], "customer": ["read", "write"], "analysis": ["read"]}'),
('operator', '操作员', '{"landing_page": ["read", "write"], "customer": ["read", "write"]}');

-- ============================================
-- 视图：客户统计
-- ============================================

CREATE OR REPLACE VIEW `v_customer_stats` AS
SELECT 
  c.status,
  COUNT(*) as count,
  COUNT(DISTINCT c.owner_id) as owner_count
FROM customers c
GROUP BY c.status;

-- ============================================
-- 索引优化建议
-- ============================================

-- 组合索引（根据实际查询优化）
-- ALTER TABLE `landing_pages` ADD INDEX `idx_category_status` (`category`, `status`);
-- ALTER TABLE `customers` ADD INDEX `idx_source_status` (`source`, `status`);
