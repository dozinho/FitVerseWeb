-- =============================================
-- FitVerse Database User Creation Script
-- =============================================
-- This script creates a dedicated database user for FitVerse
-- Run this script as a MySQL administrator (root user)
-- =============================================

-- Make sure the database exists first
CREATE DATABASE IF NOT EXISTS fitverse_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Drop user if exists (for clean reinstall)
DROP USER IF EXISTS 'fitverse_user'@'localhost';
DROP USER IF EXISTS 'fitverse_user'@'%';

-- =============================================
-- Create Database User
-- =============================================
-- IMPORTANT: Change 'FitVerse@2024!' to a strong password of your choice
-- =============================================

-- Create user for local connections
CREATE USER 'fitverse_user'@'localhost' IDENTIFIED BY 'FitVerse@2024!';

-- Create user for remote connections (optional, for remote access)
CREATE USER 'fitverse_user'@'%' IDENTIFIED BY 'FitVerse@2024!';

-- =============================================
-- Grant Permissions
-- =============================================

-- Option 1: Grant ALL privileges (Full access to fitverse_db database)
-- Use this for development or if you need full control
GRANT ALL PRIVILEGES ON fitverse_db.* TO 'fitverse_user'@'localhost';
GRANT ALL PRIVILEGES ON fitverse_db.* TO 'fitverse_user'@'%';

-- Option 2: Grant specific privileges only (More secure - recommended for production)
-- Uncomment the lines below and comment out Option 1 if you prefer limited permissions
-- GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX, REFERENCES ON fitverse_db.* TO 'fitverse_user'@'localhost';
-- GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX, REFERENCES ON fitverse_db.* TO 'fitverse_user'@'%';

-- Option 3: Grant minimal privileges (Most secure - read/write only, no schema changes)
-- Uncomment the lines below and comment out Option 1 if you prefer minimal permissions
-- GRANT SELECT, INSERT, UPDATE, DELETE ON fitverse_db.* TO 'fitverse_user'@'localhost';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON fitverse_db.* TO 'fitverse_user'@'%';

-- Apply the privilege changes
FLUSH PRIVILEGES;

-- =============================================
-- Verify User Creation
-- =============================================

SELECT 'User created successfully!' AS Status;
SELECT User, Host FROM mysql.user WHERE User = 'fitverse_user';

-- Show granted privileges
SHOW GRANTS FOR 'fitverse_user'@'localhost';
SHOW GRANTS FOR 'fitverse_user'@'%';

-- =============================================
-- Connection String for appsettings.json
-- =============================================
-- Use this connection string in your appsettings.json:
-- "DefaultConnection": "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
-- =============================================

