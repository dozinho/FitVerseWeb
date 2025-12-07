using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace FitVerse.Migrations
{
    /// <inheritdoc />
    public partial class AddUsernameToUsers : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            // Add Username column to Users table
            // Using a simple ALTER TABLE - if column exists, this will fail but migration can continue
            migrationBuilder.Sql(@"
                ALTER TABLE `Users` 
                ADD COLUMN `Username` VARCHAR(255) NULL AFTER `FullName`;
            ");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.Sql(@"
                ALTER TABLE `Users` 
                DROP COLUMN `Username`;
            ");
        }
    }
}
