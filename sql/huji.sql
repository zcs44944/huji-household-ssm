-- ------------------------------------------------------------
-- 户籍管理系统（huji）数据库脚本
-- 说明：原项目目录中未附带 .sql 文件，本脚本根据 Mapper XML / 实体类整理生成
--       MySQL 5.7+ / 8.0 均可直接导入
-- 默认管理员：admin / 123456
-- ------------------------------------------------------------

CREATE DATABASE IF NOT EXISTS `huji` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `huji`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 用户表
-- ----------------------------
DROP TABLE IF EXISTS `T_USER`;
CREATE TABLE `T_USER` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) DEFAULT NULL COMMENT '用户名',
  `password` varchar(100) DEFAULT NULL COMMENT '密码',
  `real_name` varchar(100) DEFAULT NULL COMMENT '姓名',
  `user_sex` varchar(20) DEFAULT NULL COMMENT '性别',
  `user_phone` varchar(30) DEFAULT NULL COMMENT '手机',
  `user_text` varchar(500) DEFAULT NULL COMMENT '备注',
  `user_type` varchar(20) DEFAULT '普通用户' COMMENT '类型：管理员/普通用户',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_USER` (`id`, `username`, `password`, `real_name`, `user_sex`, `user_phone`, `user_text`, `user_type`) VALUES
(1, 'admin', '123456', '系统管理员', '男', '13800000001', '内置管理员账号', '管理员'),
(2, 'user', '123456', '普通用户', '女', '13800000002', '内置普通用户账号', '普通用户');

-- ----------------------------
-- 户籍信息表
-- ----------------------------
DROP TABLE IF EXISTS `T_HOUSEHOLD`;
CREATE TABLE `T_HOUSEHOLD` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `household_name` varchar(100) DEFAULT NULL COMMENT '姓名',
  `household_sex` varchar(20) DEFAULT NULL COMMENT '性别',
  `household_phone` varchar(30) DEFAULT NULL COMMENT '电话',
  `household_area` varchar(100) DEFAULT NULL COMMENT '所在区',
  `household_houseno` varchar(50) DEFAULT NULL COMMENT '房屋号',
  `household_unit` varchar(50) DEFAULT NULL COMMENT '单元',
  `household_style` varchar(100) DEFAULT NULL COMMENT '户型',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_HOUSEHOLD` (`id`, `household_name`, `household_sex`, `household_phone`, `household_area`, `household_houseno`, `household_unit`, `household_style`) VALUES
(1, '张三', '男', '13800000011', '东城区', '1栋101', '1单元', '两室一厅'),
(2, '李四', '女', '13800000012', '西城区', '2栋302', '2单元', '三室一厅'),
(3, '王五', '男', '13800000013', '南城区', '3栋505', '1单元', '一室一厅');

-- ----------------------------
-- 迁入信息表
-- ----------------------------
DROP TABLE IF EXISTS `T_IMMIGRATION`;
CREATE TABLE `T_IMMIGRATION` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `immigration_name` varchar(100) DEFAULT NULL COMMENT '姓名',
  `immigration_no` varchar(100) DEFAULT NULL COMMENT '迁入编号',
  `immigration_time` varchar(50) DEFAULT NULL COMMENT '迁入时间',
  `immigration_text` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_IMMIGRATION` (`id`, `immigration_name`, `immigration_no`, `immigration_time`, `immigration_text`) VALUES
(1, '张三', 'QR20260001', '2026-01-10', '因工作迁入'),
(2, '赵六', 'QR20260002', '2026-02-18', '因购房迁入');

-- ----------------------------
-- 迁出信息表
-- ----------------------------
DROP TABLE IF EXISTS `T_OUTMIGRATION`;
CREATE TABLE `T_OUTMIGRATION` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `outmigration_name` varchar(100) DEFAULT NULL COMMENT '姓名',
  `outmigration_sex` varchar(20) DEFAULT NULL COMMENT '性别',
  `outmigration_price` varchar(50) DEFAULT NULL COMMENT '迁出金额',
  `outmigration_payway` varchar(50) DEFAULT NULL COMMENT '缴费方式',
  `outmigration_handler` varchar(100) DEFAULT NULL COMMENT '收费人员',
  `outmigration_time` varchar(50) DEFAULT NULL COMMENT '迁出时间',
  `immigration_text` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_OUTMIGRATION` (`id`, `outmigration_name`, `outmigration_sex`, `outmigration_price`, `outmigration_payway`, `outmigration_handler`, `outmigration_time`, `immigration_text`) VALUES
(1, '李四', '女', '20', '现金', '系统管理员', '2026-03-05', '因升学迁出'),
(2, '钱七', '男', '20', '微信', '系统管理员', '2026-03-20', '因工作迁出');

-- ----------------------------
-- 公告表
-- ----------------------------
DROP TABLE IF EXISTS `T_NOTICE`;
CREATE TABLE `T_NOTICE` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `notice_name` varchar(200) DEFAULT NULL COMMENT '标题',
  `notice_text` text COMMENT '内容',
  `notice_type` varchar(50) DEFAULT NULL COMMENT '类型',
  `create_date` varchar(50) DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_NOTICE` (`id`, `notice_name`, `notice_text`, `notice_type`, `create_date`) VALUES
(1, '系统使用说明', '欢迎使用户籍管理系统，管理员可对户籍、迁入、迁出信息进行维护。', '系统公告', '2026-01-01'),
(2, '户籍核对通知', '请各位居民于本月底前核对个人户籍信息，如有变更及时办理。', '业务通知', '2026-03-01');

-- ----------------------------
-- 反馈信息表
-- ----------------------------
DROP TABLE IF EXISTS `T_FEEDBACK`;
CREATE TABLE `T_FEEDBACK` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `feedback_name` varchar(100) DEFAULT NULL COMMENT '反馈人',
  `feedback_phone` varchar(30) DEFAULT NULL COMMENT '电话',
  `feedback_title` varchar(200) DEFAULT NULL COMMENT '标题',
  `feedback_text` varchar(1000) DEFAULT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `T_FEEDBACK` (`id`, `feedback_name`, `feedback_phone`, `feedback_title`, `feedback_text`) VALUES
(1, '张三', '13800000011', '信息有误', '户籍地址显示有误，已联系工作人员修改。');

SET FOREIGN_KEY_CHECKS = 1;
