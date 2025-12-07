-- Add Username column to Users table
-- Run this script if the Users table was created without the Username column

USE fitverse_db;

-- Check if column exists, if not add it
SET @col_exists = (
    SELECT COUNT(*) 
    FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = 'fitverse_db' 
    AND TABLE_NAME = 'Users' 
    AND COLUMN_NAME = 'Username'
);

SET @sql = IF(@col_exists = 0,
    'ALTER TABLE `Users` ADD COLUMN `Username` VARCHAR(255) NULL AFTER `FullName`;',
    'SELECT "Username column already exists" AS message;'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

SELECT 'Username column check completed' AS Status;

