# FitVerse Database Setup

This directory contains SQL scripts for setting up the FitVerse MySQL database.

## Files

- **create_database.sql** - Creates the database, user, and all necessary tables
- **create_user.sql** - Creates only the database user (if database already exists)
- **update_user_password.sql** - Updates the fitverse_user password
- **drop_database.sql** - Drops the entire database (use with caution!)

## Quick Start

### Option 1: Using MySQL Command Line

```bash
# Login to MySQL
mysql -u root -p

# Run the script
source Database/create_database.sql
# OR
mysql -u root -p < Database/create_database.sql
```

### Option 2: Using MySQL Workbench

1. Open MySQL Workbench
2. Connect to your MySQL server
3. File → Open SQL Script → Select `create_database.sql`
4. Execute the script (⚡ button or Ctrl+Shift+Enter)

### Option 3: Using Entity Framework Migrations (Recommended)

If you prefer to use EF Core migrations (which is the recommended approach):

```bash
# Navigate to the FitVerse project directory
cd FitVerse

# Create initial migration
dotnet ef migrations add InitialCreate

# Apply migration to database
dotnet ef database update
```

## Database User

The script creates a dedicated database user:
- **Username**: `fitverse_user`
- **Password**: `FitVerse@2024!` (change this in the script before running)
- **Permissions**: Full access to `fitverse_db` database

## Database Configuration

Update your `appsettings.json` with the created user credentials:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
  }
}
```

**Important**: Change `FitVerse@2024!` to match the password you set in the SQL script.

## Tables Created

### ASP.NET Core Identity Tables
- `AspNetUsers` - User accounts
- `AspNetRoles` - User roles
- `AspNetUserRoles` - User-role relationships
- `AspNetUserClaims` - User claims
- `AspNetUserLogins` - External login providers
- `AspNetUserTokens` - User tokens
- `AspNetRoleClaims` - Role claims

### Application Tables
- `Users` - User profile data
- `Workouts` - Workout plans
- `DietPlans` - Diet plans
- `UserProgress` - User fitness progress tracking

## Sample Data

The script includes sample data:
- Database user: `fitverse_user` with password `FitVerse@2024!` (change before production!)
- Sample workout plans (Beginner, Intermediate, Advanced)
- Sample diet plans (Weight Loss, Muscle Gain, Maintenance)

## Security Notes

⚠️ **IMPORTANT:**
- The default password `FitVerse@2024!` should be changed before production use
- Use `update_user_password.sql` to change the password after creation
- Consider using more restrictive permissions for production (see `create_user.sql` for options)
- Never commit passwords to version control - use User Secrets or environment variables

## Troubleshooting

### Error: Access Denied
- Make sure you're using a user with CREATE DATABASE privileges
- Try using the root user: `mysql -u root -p`

### Error: Database already exists
- The script uses `CREATE DATABASE IF NOT EXISTS`, so it's safe to run multiple times
- If you want to start fresh, run `drop_database.sql` first

### Error: Table already exists
- The script uses `CREATE TABLE IF NOT EXISTS`, so it's safe to run multiple times
- Existing data will not be overwritten

## Notes

- The database uses `utf8mb4` character set for full Unicode support
- All timestamps use `DATETIME` with automatic `CURRENT_TIMESTAMP`
- Foreign keys are set up with appropriate CASCADE/SET NULL behaviors
- Indexes are created on frequently queried columns

