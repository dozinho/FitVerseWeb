using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace FitVerse.Migrations
{
    /// <inheritdoc />
    public partial class AddAppUserWorkoutDietPlan : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            // Skip Identity tables - they already exist from SQL script
            // Only create the new application tables (Users, Workouts, DietPlans)

            migrationBuilder.Sql(@"
                CREATE TABLE IF NOT EXISTS `Users` (
                    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                    `FullName` VARCHAR(255) NOT NULL,
                    `Username` VARCHAR(255) NULL,
                    `Email` VARCHAR(255) NOT NULL UNIQUE,
                    `Password` VARCHAR(255) NOT NULL,
                    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                    `UpdatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                    INDEX `IX_Users_Email` (`Email`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
            ");

            migrationBuilder.Sql(@"
                CREATE TABLE IF NOT EXISTS `Workouts` (
                    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                    `Name` VARCHAR(255) NOT NULL,
                    `Description` TEXT NULL,
                    `DifficultyLevel` VARCHAR(50) NULL DEFAULT 'Beginner',
                    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                    `UpdatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                    INDEX `IX_Workouts_Name` (`Name`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
            ");

            migrationBuilder.Sql(@"
                CREATE TABLE IF NOT EXISTS `DietPlans` (
                    `Id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                    `Name` VARCHAR(255) NOT NULL,
                    `Description` TEXT NULL,
                    `PlanType` VARCHAR(50) NULL DEFAULT 'Maintenance',
                    `CreatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                    `UpdatedAt` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                    INDEX `IX_DietPlans_Name` (`Name`)
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
            ");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql("DROP TABLE IF EXISTS `DietPlans`;");
            migrationBuilder.Sql("DROP TABLE IF EXISTS `Workouts`;");
            migrationBuilder.Sql("DROP TABLE IF EXISTS `Users`;");
        }
    }
}
