-- 智能环境监测系统 init.sql
-- MySQL 8.x，执行前请确认 root 密码，必要时修改 DBUtil 中的连接串

DROP DATABASE IF EXISTS iot_monitor;
CREATE DATABASE iot_monitor DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE iot_monitor;

-- 用户表（登录认证）
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    nickname VARCHAR(50)
);

-- 设备表
CREATE TABLE devices (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    type VARCHAR(50) DEFAULT '温湿度传感器',
    status TINYINT DEFAULT 1 COMMENT '1在线 0离线'
);

-- 采集数据表
CREATE TABLE sensor_data (
    id INT PRIMARY KEY AUTO_INCREMENT,
    device_id INT NOT NULL,
    ts DATETIME DEFAULT CURRENT_TIMESTAMP,
    temperature DECIMAL(4,1),
    humidity DECIMAL(4,1)
);

-- 告警表
CREATE TABLE alerts (
    id INT PRIMARY KEY AUTO_INCREMENT,
    device_id INT NOT NULL,
    level VARCHAR(20) DEFAULT '警告',
    message VARCHAR(255),
    ts DATETIME DEFAULT CURRENT_TIMESTAMP,
    handled TINYINT DEFAULT 0 COMMENT '0未处理 1已处理'
);

-- 初始数据
INSERT INTO users (username, password, nickname) VALUES ('admin', '123456', '系统管理员');
INSERT INTO devices (name, location, type, status) VALUES
('机房A温湿度传感器', '一号机房', '温湿度传感器', 1),

-- 造几条测试数据
INSERT INTO sensor_data (device_id, ts, temperature, humidity) VALUES
(1, '2026-12-15 08:00', 24.5, 55.0),
(1, '2026-12-15 09:00', 25.8, 58.2),
(1, '2026-12-15 10:00', 36.2, 82.5),

INSERT INTO alerts (device_id, level, message, ts, handled) VALUES
(1, '警告', '温度36.2°C超过阈值35°C', '2026-12-15 10:00', 0);
