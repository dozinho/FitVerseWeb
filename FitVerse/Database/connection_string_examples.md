# MySQL Connection String Examples for FitVerse

## Standard Connection String Format

```
Server=server_address;Database=database_name;User=username;Password=password;Port=port_number;
```

## Common Connection String Examples

### 1. Local MySQL Server (Default)
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"
```

### 2. Local MySQL with No Password
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=;Port=3306;"
```

### 3. Remote MySQL Server
```json
"DefaultConnection": "Server=192.168.1.100;Database=fitverse_db;User=fitverse_user;Password=secure_password;Port=3306;"
```

### 4. MySQL with SSL
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;SslMode=Required;"
```

### 5. MySQL with Connection Pooling
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;Pooling=true;Min Pool Size=0;Max Pool Size=100;"
```

### 6. MySQL with Timeout Settings
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;Connection Timeout=30;Command Timeout=30;"
```

### 7. MySQL with Character Set
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;CharSet=utf8mb4;"
```

### 8. Complete Example with All Options
```json
"DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;CharSet=utf8mb4;SslMode=None;Pooling=true;Min Pool Size=0;Max Pool Size=100;Connection Timeout=30;"
```

## Alternative Connection String Formats

### Using UID and PWD
```
Server=localhost;Database=fitverse_db;Uid=root;Pwd=your_password;Port=3306;
```

### Using Data Source
```
Data Source=localhost;Initial Catalog=fitverse_db;User Id=root;Password=your_password;Port=3306;
```

## Security Best Practices

### 1. Use User Secrets for Development (Recommended)
```bash
# Set connection string in user secrets
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"
```

### 2. Use Environment Variables for Production
```bash
# Set environment variable
export ConnectionStrings__DefaultConnection="Server=localhost;Database=fitverse_db;User=root;Password=your_password;Port=3306;"
```

### 3. Use Azure Key Vault or AWS Secrets Manager for Cloud Deployments

## Configuration Files

### appsettings.json (Development - can have placeholder)
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=localhost;Database=fitverse_db;User=root;Password=;Port=3306;"
  }
}
```

### appsettings.Production.json (Never commit passwords!)
```json
{
  "ConnectionStrings": {
    "DefaultConnection": "Server=prod_server;Database=fitverse_db;User=prod_user;Password=USE_ENVIRONMENT_VARIABLE;Port=3306;"
  }
}
```

## Troubleshooting Connection Strings

### Common Issues:

1. **"Access Denied" Error**
   - Check username and password
   - Verify user has permissions on the database
   - Check if user is allowed to connect from your IP

2. **"Unknown Database" Error**
   - Make sure database exists: `CREATE DATABASE fitverse_db;`
   - Check database name spelling

3. **"Can't connect to MySQL server"**
   - Verify MySQL server is running
   - Check if port 3306 is correct
   - Check firewall settings
   - For remote connections, ensure MySQL allows remote connections

4. **"Connection Timeout"**
   - Increase Connection Timeout value
   - Check network connectivity
   - Verify server is accessible

## Testing Your Connection String

You can test your connection string using MySQL command line:
```bash
mysql -h localhost -u root -p -P 3306 fitverse_db
```

Or using MySQL Workbench to test the connection before using it in the app.

