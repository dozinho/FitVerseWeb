-- =============================================
-- FitVerse Quick Database Setup
-- =============================================
-- This script only creates the database
-- Use Entity Framework migrations for tables
-- =============================================

-- Create the database
CREATE DATABASE IF NOT EXISTS fitverse_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Grant privileges (adjust username as needed)
-- GRANT ALL PRIVILEGES ON fitverse_db.* TO 'your_username'@'localhost';
-- FLUSH PRIVILEGES;

SELECT 'Database created successfully! Now run: dotnet ef database update' AS Status;

