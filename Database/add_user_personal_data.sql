-- =======================================================================
-- Migration Script: Add User Personal Workouts/Diet Plans Support
-- =======================================================================
-- Purpose: Add UserId columns to Workouts and DietPlans tables to support
--          personal workouts/diet plans created by users.
--          NULL UserId = admin/global workout/diet plan
--          Non-NULL UserId = personal workout/diet plan for that user
-- =======================================================================

USE fitverse_unified_db;

-- Add UserId column to Workouts table (nullable, so existing admin workouts remain valid)
ALTER TABLE Workouts 
ADD COLUMN IF NOT EXISTS UserId INT NULL AFTER Id,
ADD INDEX IF NOT EXISTS IX_Workouts_UserId (UserId),
ADD CONSTRAINT FK_Workouts_Users_UserId 
    FOREIGN KEY (UserId) REFERENCES Users (Id) ON DELETE CASCADE;

-- Add UserId column to DietPlans table (nullable, so existing admin diet plans remain valid)
ALTER TABLE DietPlans 
ADD COLUMN IF NOT EXISTS UserId INT NULL AFTER Id,
ADD INDEX IF NOT EXISTS IX_DietPlans_UserId (UserId),
ADD CONSTRAINT FK_DietPlans_Users_UserId 
    FOREIGN KEY (UserId) REFERENCES Users (Id) ON DELETE CASCADE;

SELECT 'Migration completed: UserId columns added to Workouts and DietPlans' AS Status;


