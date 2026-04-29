-- ============================================
-- 在线挂号系统 - 数据库建表脚本
-- 数据库: MySQL 8.0+
-- ============================================

CREATE DATABASE IF NOT EXISTS online_registration
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE online_registration;

-- ----------------------------
-- 1. 用户表
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username`    VARCHAR(50)  NOT NULL COMMENT '用户名',
  `password`    VARCHAR(255) NOT NULL COMMENT '密码(加密存储)',
  `phone`       VARCHAR(20)  DEFAULT NULL COMMENT '手机号',
  `email`       VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  UNIQUE KEY `uk_phone` (`phone`),
  UNIQUE KEY `uk_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 2. 就诊人表
-- ----------------------------
DROP TABLE IF EXISTS `patient`;
CREATE TABLE `patient` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '就诊人ID',
  `user_id`     BIGINT       NOT NULL COMMENT '所属用户ID',
  `name`        VARCHAR(50)  NOT NULL COMMENT '就诊人姓名',
  `id_card`     VARCHAR(18)  NOT NULL COMMENT '身份证号',
  `phone`       VARCHAR(20)  NOT NULL COMMENT '手机号',
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_patient_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='就诊人表';

-- ----------------------------
-- 3. 科室表
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT COMMENT '科室ID',
  `name`        VARCHAR(50)  NOT NULL COMMENT '科室名称',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '科室简介',
  `created_at`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='科室表';

-- ----------------------------
-- 4. 医生表
-- ----------------------------
DROP TABLE IF EXISTS `doctor`;
CREATE TABLE `doctor` (
  `id`            BIGINT       NOT NULL AUTO_INCREMENT COMMENT '医生ID',
  `department_id` BIGINT       NOT NULL COMMENT '所属科室ID',
  `name`          VARCHAR(50)  NOT NULL COMMENT '医生姓名',
  `title`         VARCHAR(50)  NOT NULL COMMENT '职称(如:主任医师、副主任医师、主治医师)',
  `specialty`     VARCHAR(500) DEFAULT NULL COMMENT '专长',
  `introduction`  TEXT         DEFAULT NULL COMMENT '简介',
  `created_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_department_id` (`department_id`),
  CONSTRAINT `fk_doctor_department` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='医生表';

-- ----------------------------
-- 5. 号源/排班表
-- ----------------------------
DROP TABLE IF EXISTS `schedule`;
CREATE TABLE `schedule` (
  `id`               BIGINT       NOT NULL AUTO_INCREMENT COMMENT '排班ID',
  `doctor_id`        BIGINT       NOT NULL COMMENT '医生ID',
  `schedule_date`    DATE         NOT NULL COMMENT '排班日期',
  `time_slot`        VARCHAR(10)  NOT NULL COMMENT '时段(MORNING/AFTERNOON)',
  `total_quota`      INT          NOT NULL DEFAULT 0 COMMENT '总号源数',
  `available_quota`  INT          NOT NULL DEFAULT 0 COMMENT '剩余号源数',
  `status`           VARCHAR(20)  NOT NULL DEFAULT 'AVAILABLE' COMMENT '状态(AVAILABLE/FULL/CLOSED)',
  `version`          INT          NOT NULL DEFAULT 0 COMMENT '乐观锁版本号',
  `created_at`       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`       DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_doctor_date_slot` (`doctor_id`, `schedule_date`, `time_slot`),
  KEY `idx_schedule_date` (`schedule_date`),
  CONSTRAINT `fk_schedule_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='号源/排班表';

-- ----------------------------
-- 6. 预约记录表
-- ----------------------------
DROP TABLE IF EXISTS `appointment`;
CREATE TABLE `appointment` (
  `id`              BIGINT       NOT NULL AUTO_INCREMENT COMMENT '预约ID',
  `appointment_no`  VARCHAR(32)  NOT NULL COMMENT '唯一预约号',
  `user_id`         BIGINT       NOT NULL COMMENT '用户ID',
  `patient_id`      BIGINT       NOT NULL COMMENT '就诊人ID',
  `doctor_id`       BIGINT       NOT NULL COMMENT '医生ID',
  `schedule_id`     BIGINT       NOT NULL COMMENT '排班ID',
  `department_id`   BIGINT       NOT NULL COMMENT '科室ID',
  `appointment_date` DATE        NOT NULL COMMENT '预约日期',
  `time_slot`       VARCHAR(10)  NOT NULL COMMENT '时段(MORNING/AFTERNOON)',
  `status`          VARCHAR(20)  NOT NULL DEFAULT 'PENDING' COMMENT '状态(PENDING待就诊/CANCELLED已取消/COMPLETED已完成)',
  `cancel_time`     DATETIME     DEFAULT NULL COMMENT '取消时间',
  `created_at`      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_at`      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_appointment_no` (`appointment_no`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_patient_id` (`patient_id`),
  KEY `idx_doctor_id` (`doctor_id`),
  KEY `idx_schedule_id` (`schedule_id`),
  KEY `idx_appointment_date` (`appointment_date`),
  KEY `idx_user_status` (`user_id`, `status`),
  CONSTRAINT `fk_appointment_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `fk_appointment_patient` FOREIGN KEY (`patient_id`) REFERENCES `patient` (`id`),
  CONSTRAINT `fk_appointment_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctor` (`id`),
  CONSTRAINT `fk_appointment_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `schedule` (`id`),
  CONSTRAINT `fk_appointment_department` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='预约记录表';
