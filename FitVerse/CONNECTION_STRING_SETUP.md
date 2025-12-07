# Connection String Setup Guide

## Current Configuration

The connection string is configured in:
- `appsettings.json` - Production/Default settings
- `appsettings.Development.json` - Development settings

## Quick Setup

### Step 1: Create Database User (Run SQL Script)

First, create the database and user by running:
```bash
mysql -u root -p < Database/create_database.sql
```

This will create:
- Database: `fitverse_db`
- User: `fitverse_user`
- Password: `FitVerse@2024!` (change this in the script if needed)

### Step 2: Update Connection String

Edit `appsettings.json` or `appsettings.Development.json`:

```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
  }
}
```

**Replace:**
- `FitVerse@2024!` with the password you set in the SQL script
- `fitverse_user` with your MySQL username (if different)
- `localhost` with your MySQL server address (if remote)
- `3306` with your MySQL port (if different)

### Step 2: Verify MySQL Server is Running

```bash
# Check if MySQL is running
mysql --version

# Or test connection
mysql -u root -p
```

### Step 3: Create Database (if not exists)

```sql
CREATE DATABASE IF NOT EXISTS fitverse_db;
```

## Secure Setup (Recommended for Development)

### Option 1: Use User Secrets (Best for Development)

```bash
# Navigate to project directory
cd FitVerse

# Initialize user secrets (if not already done)
dotnet user-secrets init

# Set connection string
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"

# Verify it was set
dotnet user-secrets list
```

Then remove the connection string from `appsettings.json` or leave a placeholder.

### Option 2: Use Environment Variables

**Windows (PowerShell):**
```powershell
$env:ConnectionStrings__DefaultConnection = "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"
```

**Windows (Command Prompt):**
```cmd
set ConnectionStrings__DefaultConnection=Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;
```

**Linux/Mac:**
```bash
export ConnectionStrings__DefaultConnection="Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"
```

## Connection String Examples

### Basic (Local, No Password)
```
Server=localhost;Database=fitverse_db;User=root;Password=;Port=3306;
```

### Basic (Local, With Password)
```
Server=localhost;Database=fitverse_db;User=root;Password=mypassword;Port=3306;
```

### Remote Server
```
Server=192.168.1.100;Database=fitverse_db;User=fitverse_user;Password=securepass;Port=3306;
```

### With SSL
```
Server=localhost;Database=fitverse_db;User=root;Password=mypassword;Port=3306;SslMode=Required;
```

### With Connection Pooling
```
Server=localhost;Database=fitverse_db;User=root;Password=mypassword;Port=3306;Pooling=true;Min Pool Size=0;Max Pool Size=100;
```

## Testing the Connection

### Method 1: Run the Application
```bash
dotnet run
```
If the connection string is correct, the app will start. If not, you'll see an error.

### Method 2: Test with MySQL Client
```bash
mysql -h localhost -u root -p -P 3306 fitverse_db
```

### Method 3: Check Connection in Code
The app will automatically test the connection when it starts. Check the console output for any connection errors.

## Troubleshooting

### Error: "Access denied for user"
- **Solution**: Check username and password
- Verify user exists: `SELECT User FROM mysql.user;`
- Grant permissions: `GRANT ALL PRIVILEGES ON fitverse_db.* TO 'root'@'localhost';`

### Error: "Unknown database 'fitverse_db'"
- **Solution**: Create the database first
- Run: `CREATE DATABASE fitverse_db;`

### Error: "Can't connect to MySQL server"
- **Solution**: 
  - Check if MySQL service is running
  - Verify server address and port
  - Check firewall settings
  - For remote: Ensure MySQL allows remote connections

### Error: "Connection timeout"
- **Solution**: 
  - Increase timeout: `Connection Timeout=60;`
  - Check network connectivity
  - Verify server is accessible

## Current Connection String Location

The connection string is read from:
1. Environment variables (highest priority)
2. User Secrets (development)
3. `appsettings.Development.json` (development)
4. `appsettings.json` (fallback)

## Security Notes

⚠️ **IMPORTANT:**
- Never commit passwords to version control
- Use User Secrets for development
- Use environment variables or secret managers for production
- Consider using a dedicated database user (not root) for the application

## Next Steps

After setting up the connection string:
1. Create the database (if using SQL script)
2. Run migrations: `dotnet ef database update`
3. Test the application: `dotnet run`

