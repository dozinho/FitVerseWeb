-- =============================================
-- FitVerse Database Setup Script for MySQL
-- =============================================
-- This script creates the database, user, and all necessary tables
-- Run this script as a MySQL administrator (root user)
-- =============================================

-- Create the database
CREATE DATABASE IF NOT EXISTS fitverse_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Use the database
USE fitverse_db;

-- =============================================
-- Create Database User and Set Permissions
-- =============================================

-- Drop user if exists (for clean reinstall)
DROP USER IF EXISTS 'fitverse_user'@'localhost';
DROP USER IF EXISTS 'fitverse_user'@'%';

-- Create dedicated database user for FitVerse application
-- Change 'FitVerse@2024!' to your desired password
CREATE USER 'fitverse_user'@'localhost' IDENTIFIED BY 'FitVerse@2024!';
CREATE USER 'fitverse_user'@'%' IDENTIFIED BY 'FitVerse@2024!';

-- Grant all privileges on fitverse_db database to the user
-- This allows the user to create tables, insert, update, delete data, etc.
GRANT ALL PRIVILEGES ON fitverse_db.* TO 'fitverse_user'@'localhost';
GRANT ALL PRIVILEGES ON fitverse_db.* TO 'fitverse_user'@'%';

-- Alternative: Grant specific privileges only (more secure)
-- Uncomment below and comment out the GRANT ALL above if you prefer limited permissions
-- GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX ON fitverse_db.* TO 'fitverse_user'@'localhost';
-- GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, ALTER, INDEX ON fitverse_db.* TO 'fitverse_user'@'%';

-- Flush privileges to apply changes
FLUSH PRIVILEGES;

-- Display user information
SELECT 'User created successfully!' AS Status;
SELECT User, Host FROM mysql.user WHERE User = 'fitverse_user';

-- =============================================
-- ASP.NET Core Identity Tables
-- =============================================

-- AspNetUsers table (extends IdentityUser)
CREATE TABLE IF NOT EXISTS AspNetUsers (
    Id VARCHAR(255) NOT NULL PRIMARY KEY,
    UserName VARCHAR(256) NULL,
    NormalizedUserName VARCHAR(256) NULL,
    Email VARCHAR(256) NULL,
    NormalizedEmail VARCHAR(256) NULL,
    EmailConfirmed TINYINT(1) NOT NULL DEFAULT 0,
    PasswordHash TEXT NULL,
    SecurityStamp VARCHAR(255) NULL,
    ConcurrencyStamp VARCHAR(255) NULL,
    PhoneNumber TEXT NULL,
    PhoneNumberConfirmed TINYINT(1) NOT NULL DEFAULT 0,
    TwoFactorEnabled TINYINT(1) NOT NULL DEFAULT 0,
    LockoutEnd DATETIME(6) NULL,
    LockoutEnabled TINYINT(1) NOT NULL DEFAULT 0,
    AccessFailedCount INT NOT NULL DEFAULT 0,
    INDEX IX_AspNetUsers_Email (Email(191)),
    INDEX IX_AspNetUsers_NormalizedEmail (NormalizedEmail(191)),
    INDEX IX_AspNetUsers_NormalizedUserName (NormalizedUserName(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetRoles table
CREATE TABLE IF NOT EXISTS AspNetRoles (
    Id VARCHAR(255) NOT NULL PRIMARY KEY,
    Name VARCHAR(256) NULL,
    NormalizedName VARCHAR(256) NULL,
    ConcurrencyStamp VARCHAR(255) NULL,
    UNIQUE INDEX RoleNameIndex (NormalizedName(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetUserRoles table (many-to-many relationship)
CREATE TABLE IF NOT EXISTS AspNetUserRoles (
    UserId VARCHAR(255) NOT NULL,
    RoleId VARCHAR(255) NOT NULL,
    PRIMARY KEY (UserId, RoleId),
    INDEX IX_AspNetUserRoles_RoleId (RoleId),
    CONSTRAINT FK_AspNetUserRoles_AspNetRoles_RoleId 
        FOREIGN KEY (RoleId) REFERENCES AspNetRoles (Id) ON DELETE CASCADE,
    CONSTRAINT FK_AspNetUserRoles_AspNetUsers_UserId 
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetUserClaims table
CREATE TABLE IF NOT EXISTS AspNetUserClaims (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UserId VARCHAR(255) NOT NULL,
    ClaimType TEXT NULL,
    ClaimValue TEXT NULL,
    INDEX IX_AspNetUserClaims_UserId (UserId),
    CONSTRAINT FK_AspNetUserClaims_AspNetUsers_UserId 
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetUserLogins table
CREATE TABLE IF NOT EXISTS AspNetUserLogins (
    LoginProvider VARCHAR(255) NOT NULL,
    ProviderKey VARCHAR(255) NOT NULL,
    ProviderDisplayName TEXT NULL,
    UserId VARCHAR(255) NOT NULL,
    PRIMARY KEY (LoginProvider, ProviderKey),
    INDEX IX_AspNetUserLogins_UserId (UserId),
    CONSTRAINT FK_AspNetUserLogins_AspNetUsers_UserId 
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetUserTokens table
CREATE TABLE IF NOT EXISTS AspNetUserTokens (
    UserId VARCHAR(255) NOT NULL,
    LoginProvider VARCHAR(255) NOT NULL,
    Name VARCHAR(255) NOT NULL,
    Value TEXT NULL,
    PRIMARY KEY (UserId, LoginProvider, Name),
    CONSTRAINT FK_AspNetUserTokens_AspNetUsers_UserId 
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- AspNetRoleClaims table
CREATE TABLE IF NOT EXISTS AspNetRoleClaims (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    RoleId VARCHAR(255) NOT NULL,
    ClaimType TEXT NULL,
    ClaimValue TEXT NULL,
    INDEX IX_AspNetRoleClaims_RoleId (RoleId),
    CONSTRAINT FK_AspNetRoleClaims_AspNetRoles_RoleId 
        FOREIGN KEY (RoleId) REFERENCES AspNetRoles (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Application-Specific Tables
-- =============================================

-- Users table (for storing user profile data)
CREATE TABLE IF NOT EXISTS Users (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_Users_Email (Email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Workouts table
CREATE TABLE IF NOT EXISTS Workouts (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Description TEXT NULL,
    DifficultyLevel VARCHAR(50) NULL DEFAULT 'Beginner',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_Workouts_Name (Name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- DietPlans table
CREATE TABLE IF NOT EXISTS DietPlans (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Description TEXT NULL,
    PlanType VARCHAR(50) NULL DEFAULT 'Maintenance',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_DietPlans_Name (Name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- UserProgress table (for tracking user fitness progress)
CREATE TABLE IF NOT EXISTS UserProgress (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UserId INT NULL,
    CurrentWeight DECIMAL(5,2) NULL,
    GoalWeight DECIMAL(5,2) NULL,
    WorkoutStreak INT NOT NULL DEFAULT 0,
    CaloriesBurnedThisWeek INT NOT NULL DEFAULT 0,
    ProgressDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Notes TEXT NULL,
    INDEX IX_UserProgress_UserId (UserId),
    CONSTRAINT FK_UserProgress_Users_UserId 
        FOREIGN KEY (UserId) REFERENCES Users (Id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- Insert Sample Data (Optional)
-- =============================================

-- Insert default admin user (for Identity)
-- Password: Admin@123 (you should change this after first login)
INSERT IGNORE INTO AspNetUsers (
    Id, UserName, NormalizedUserName, Email, NormalizedEmail, 
    EmailConfirmed, PasswordHash, SecurityStamp, ConcurrencyStamp,
    LockoutEnabled, AccessFailedCount
) VALUES (
    'admin-id-001',
    'admin',
    'ADMIN',
    'admin@fitverse.com',
    'ADMIN@FITVERSE.COM',
    1,
    'AQAAAAIAAYagAAAAEExampleHashHere', -- Replace with actual hash
    'SecurityStamp123',
    'ConcurrencyStamp123',
    0,
    0
);

-- Insert sample workouts
INSERT IGNORE INTO Workouts (Name, Description, DifficultyLevel) VALUES
('Beginner Workout', '10 Push-ups, 20 Squats, 15 Sit-ups, 10 Lunges per leg', 'Beginner'),
('Intermediate Workout', '20 Push-ups, 30 Squats, 20 Sit-ups, 15 Burpees', 'Intermediate'),
('Advanced Workout', '30 Push-ups, 50 Squats, 25 Burpees, 20 Lunges per leg', 'Advanced');

-- Insert sample diet plans
INSERT IGNORE INTO DietPlans (Name, Description, PlanType) VALUES
('Weight Loss Plan', 'Breakfast: Oatmeal with fruits, Lunch: Grilled chicken salad, Dinner: Vegetable soup, Snacks: Nuts or yogurt', 'Weight Loss'),
('Muscle Gain Plan', 'Breakfast: Eggs & avocado toast, Lunch: Brown rice & salmon, Dinner: Chicken breast with quinoa, Snacks: Protein shake', 'Muscle Gain'),
('Maintenance Plan', 'Balanced mix of protein, carbs, and fats. Focus on portion control and hydration', 'Maintenance');

-- =============================================
-- Script completed successfully
-- =============================================

SELECT 'Database setup completed successfully!' AS Status;

-- =============================================
-- Connection String for appsettings.json
-- =============================================
-- Use this connection string in your appsettings.json:
-- "DefaultConnection": "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
-- 
-- IMPORTANT: Change 'FitVerse@2024!' to match the password you set above
-- =============================================

