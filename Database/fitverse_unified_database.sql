-- =======================================================================
-- FitVerse Unified Database Setup Script (MySQL 8+)
-- =======================================================================
-- Purpose :
--   * Provision a single database that both the Blazor (FitVerse) and
--     Xamarin (FitVerseXamarin) clients will share.
--   * Create the required MySQL login with the appropriate privileges.
--   * Create all application + ASP.NET Core Identity tables so both
--     clients operate on the same data set.
--   * Seed baseline reference data for workouts and diet plans.
--
-- Usage   :
--   mysql -u root -p < fitverse_unified_database.sql
--
-- Connection String (copy into appsettings.json / config.json):
--   Server=localhost;Database=fitverse_unified_db;User=fitverse_unified;
--   Password=FitVerseUnified@2024!;Port=3306;
--
-- NOTE: Update host/user/password as needed for your environment.
-- =======================================================================

-- -----------------------------------------------------------------------
-- 1. Create database
-- -----------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS fitverse_unified_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE fitverse_unified_db;

-- -----------------------------------------------------------------------
-- 2. Create dedicated application user
-- -----------------------------------------------------------------------
DROP USER IF EXISTS 'fitverse_unified'@'localhost';
DROP USER IF EXISTS 'fitverse_unified'@'%';

CREATE USER 'fitverse_unified'@'localhost' IDENTIFIED BY 'FitVerseUnified@2024!';
CREATE USER 'fitverse_unified'@'%' IDENTIFIED BY 'FitVerseUnified@2024!';

GRANT ALL PRIVILEGES ON fitverse_unified_db.* TO 'fitverse_unified'@'localhost';
GRANT ALL PRIVILEGES ON fitverse_unified_db.* TO 'fitverse_unified'@'%';

FLUSH PRIVILEGES;

-- -----------------------------------------------------------------------
-- 3. ASP.NET Core Identity tables (Blazor uses Identity)
-- -----------------------------------------------------------------------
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

CREATE TABLE IF NOT EXISTS AspNetRoles (
    Id VARCHAR(255) NOT NULL PRIMARY KEY,
    Name VARCHAR(256) NULL,
    NormalizedName VARCHAR(256) NULL,
    ConcurrencyStamp VARCHAR(255) NULL,
    UNIQUE INDEX RoleNameIndex (NormalizedName(191))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

CREATE TABLE IF NOT EXISTS AspNetUserClaims (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    UserId VARCHAR(255) NOT NULL,
    ClaimType TEXT NULL,
    ClaimValue TEXT NULL,
    INDEX IX_AspNetUserClaims_UserId (UserId),
    CONSTRAINT FK_AspNetUserClaims_AspNetUsers_UserId
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

CREATE TABLE IF NOT EXISTS AspNetUserTokens (
    UserId VARCHAR(255) NOT NULL,
    LoginProvider VARCHAR(255) NOT NULL,
    Name VARCHAR(255) NOT NULL,
    Value TEXT NULL,
    PRIMARY KEY (UserId, LoginProvider, Name),
    CONSTRAINT FK_AspNetUserTokens_AspNetUsers_UserId
        FOREIGN KEY (UserId) REFERENCES AspNetUsers (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS AspNetRoleClaims (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    RoleId VARCHAR(255) NOT NULL,
    ClaimType TEXT NULL,
    ClaimValue TEXT NULL,
    INDEX IX_AspNetRoleClaims_RoleId (RoleId),
    CONSTRAINT FK_AspNetRoleClaims_AspNetRoles_RoleId
        FOREIGN KEY (RoleId) REFERENCES AspNetRoles (Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------
-- 4. Application-specific tables shared by both clients
-- -----------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Users (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Username VARCHAR(255) NOT NULL UNIQUE,
    Email VARCHAR(255) NOT NULL UNIQUE,
    Password VARCHAR(255) NOT NULL,
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_Users_Email (Email),
    INDEX IX_Users_Username (Username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS Workouts (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Description TEXT NULL,
    DifficultyLevel VARCHAR(50) NULL DEFAULT 'Beginner',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_Workouts_Name (Name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS DietPlans (
    Id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Description TEXT NULL,
    PlanType VARCHAR(50) NULL DEFAULT 'Maintenance',
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX IX_DietPlans_Name (Name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

-- -----------------------------------------------------------------------
-- 5. Seed baseline data (optional but helpful for parity)
-- -----------------------------------------------------------------------
INSERT IGNORE INTO Workouts (Name, Description, DifficultyLevel) VALUES
('Beginner Workout', '10 Push-ups, 20 Squats, 15 Sit-ups, 10 Lunges per leg', 'Beginner'),
('Intermediate Workout', '20 Push-ups, 30 Squats, 20 Sit-ups, 15 Burpees', 'Intermediate'),
('Advanced Workout', '30 Push-ups, 50 Squats, 25 Burpees, 20 Lunges per leg', 'Advanced');

INSERT IGNORE INTO DietPlans (Name, Description, PlanType) VALUES
('Weight Loss Plan', 'Breakfast: Oatmeal with fruits, Lunch: Grilled chicken salad, Dinner: Vegetable soup, Snacks: Nuts or yogurt', 'Weight Loss'),
('Muscle Gain Plan', 'Breakfast: Eggs & avocado toast, Lunch: Brown rice & salmon, Dinner: Chicken breast with quinoa, Snacks: Protein shake', 'Muscle Gain'),
('Maintenance Plan', 'Balanced mix of protein, carbs, and fats. Focus on portion control and hydration', 'Maintenance');

-- Seed universal admin account in Users table (password currently admin123)
INSERT INTO Users (FullName, Username, Email, Password, CreatedAt, UpdatedAt)
VALUES ('FitVerse Administrator', 'admin', 'admin@fitverse.com', 'admin123', UTC_TIMESTAMP(), UTC_TIMESTAMP())
ON DUPLICATE KEY UPDATE
    FullName = VALUES(FullName),
    Password = VALUES(Password),
    UpdatedAt = UTC_TIMESTAMP();

-- -----------------------------------------------------------------------
-- 6. Helpful status output
-- -----------------------------------------------------------------------
SELECT 'fitverse_unified_db provisioned successfully.' AS Status;
SELECT 'Use this connection string:' AS Info,
       'Server=localhost;Database=fitverse_unified_db;User=fitverse_unified;Password=FitVerseUnified@2024!;Port=3306;' AS ConnectionString;

-- =======================================================================
-- End of script
-- =======================================================================

