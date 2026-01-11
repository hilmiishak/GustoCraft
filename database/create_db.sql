-- Gustocraft Database Creation Script
-- Run this after connecting to MySQL as root

-- Create database
CREATE DATABASE IF NOT EXISTS gustocraft CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user
CREATE USER IF NOT EXISTS 'gustocraft'@'localhost' IDENTIFIED BY 'GustoCraft@2025';

-- Grant privileges
GRANT ALL PRIVILEGES ON gustocraft.* TO 'gustocraft'@'localhost';
FLUSH PRIVILEGES;

-- Show databases to verify
SHOW DATABASES;

-- Use the database
USE gustocraft;
