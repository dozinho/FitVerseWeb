-- =============================================
-- FitVerse User Password Update Script
-- =============================================
-- Use this script to change the fitverse_user password
-- Run this script as a MySQL administrator (root user)
-- =============================================

-- Change password for localhost user
ALTER USER 'fitverse_user'@'localhost' IDENTIFIED BY 'NEW_PASSWORD_HERE';

-- Change password for remote user (if exists)
ALTER USER 'fitverse_user'@'%' IDENTIFIED BY 'NEW_PASSWORD_HERE';

-- Apply changes
FLUSH PRIVILEGES;

SELECT 'Password updated successfully!' AS Status;
SELECT 'Remember to update your appsettings.json connection string!' AS Reminder;

