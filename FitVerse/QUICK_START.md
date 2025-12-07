# FitVerse Quick Start Guide

## 🔐 Login Credentials

### Admin Login
- **Username:** `admin`
- **Password:** `admin123`
- **Login Type:** Select `Admin`

### User Login
- Must register first at `/signup`
- Use your registered email and password
- **Login Type:** Select `User`

### Database Connection
- **User:** `fitverse_user`
- **Password:** `FitVerse@2024!`
- **Database:** `fitverse_db`

---

## 1. Create Database and User

### Run the SQL script to create database and user
```bash
mysql -u root -p < Database/create_database.sql
```

This creates:
- Database: `fitverse_db`
- User: `fitverse_user` 
- Password: `FitVerse@2024!` (change in script if needed)

## 2. Configure Connection String

### Option A: Edit appsettings.json directly
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
  }
}
```

### Option B: Use User Secrets (Recommended)
```bash
cd FitVerse
dotnet user-secrets init
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;"
```

## 3. Create Database Tables

### Option A: Using SQL Script
```bash
mysql -u root -p < Database/create_database.sql
```

### Option B: Using EF Migrations
```bash
cd FitVerse
dotnet ef migrations add InitialCreate
dotnet ef database update
```

## 4. Run the Application
```bash
cd FitVerse
dotnet run
```

## Connection String Format
```
Server=HOST;Database=DATABASE_NAME;User=USERNAME;Password=PASSWORD;Port=PORT;
```

**Example (Using created user):**
```
Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;
```

## Common Connection Strings

### Using Created User (Recommended)
```
Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;
```

### Using Root User (Not Recommended for Production)
```
Server=localhost;Database=fitverse_db;User=root;Password=mypassword;Port=3306;
```

### Remote MySQL
```
Server=192.168.1.100;Database=fitverse_db;User=myuser;Password=mypassword;Port=3306;
```

## Troubleshooting

**Can't connect?**
1. Check MySQL is running: `mysql --version`
2. Test connection: `mysql -u root -p`
3. Verify database exists: `SHOW DATABASES;`
4. Check connection string format

**Need help?** See `CONNECTION_STRING_SETUP.md` for detailed instructions.

