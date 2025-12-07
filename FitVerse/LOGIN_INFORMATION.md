# FitVerse Login Information

## Application Login Credentials

### Admin Login
**URL:** `/login` (or navigate to Login page)

**Credentials:**
- **Username/Email:** `admin`
- **Password:** `admin123`
- **Login Type:** Select `Admin` from dropdown

**Access:** Admin Dashboard (`/admin-dashboard`)
- View all users
- Manage workouts
- Manage diet plans

---

### User Login
**URL:** `/login` (or navigate to Login page)

**Process:**
1. **First Time:** Must sign up first at `/signup`
2. **After Signup:** Use the email and password you registered with
3. **Login Type:** Select `User` from dropdown

**Credentials:** 
- Use the **Email** and **Password** you provided during registration
- Stored in session (in-memory) - will be lost on server restart

**Access:** User Home Dashboard (`/home`)
- Workout Plans
- Diet Plans
- Progress Tracker
- Profile

---

## Database Connection Credentials

### MySQL Database User
**For application connection (appsettings.json):**

- **Server:** `localhost`
- **Database:** `fitverse_db`
- **Username:** `fitverse_user`
- **Password:** `FitVerse@2024!`
- **Port:** `3306`

**Connection String:**
```
Server=localhost;Database=fitverse_db;User=fitverse_user;Password=FitVerse@2024!;Port=3306;
```

### MySQL Root User (for setup only)
**For running SQL scripts:**

- **Username:** `root`
- **Password:** (Your MySQL root password)

---

## Quick Start Guide

### 1. Start the Application
```bash
cd FitVerse
dotnet run
```

The application will be available at:
- **HTTP:** `http://localhost:5111`
- **HTTPS:** `https://localhost:7204`

### 2. Access the Application

1. Navigate to `http://localhost:5111` in your browser
2. You'll see the **Main Page** (Welcome to FitVerse)
3. Click **"Get Started"** button
4. You'll be redirected to the **Login Page**

### 3. Login Options

#### Option A: Login as Admin
1. Enter Username: `admin`
2. Enter Password: `admin123`
3. Select Login Type: `Admin`
4. Click **Login**
5. You'll be redirected to Admin Dashboard

#### Option B: Login as User
1. First, click **"Sign Up"** button
2. Fill in the registration form:
   - Full Name
   - Email
   - Password
   - Confirm Password
3. Click **"Sign Up"**
4. You'll be redirected to Login page
5. Enter your registered Email and Password
6. Select Login Type: `User`
7. Click **Login**
8. You'll be redirected to User Home Dashboard

---

## Application Routes

### Public Routes
- `/` - Main/Welcome page
- `/login` - Login page
- `/signup` - User registration page

### User Routes (after login)
- `/home` - User dashboard
- `/workout` - Workout plans
- `/diet` - Diet plans
- `/progress` - Progress tracker
- `/profile` - User profile

### Admin Routes (after admin login)
- `/admin-dashboard` - Admin dashboard
- `/view-users` - View all registered users
- `/manage-workout` - Manage workout plans
- `/manage-diet` - Manage diet plans

---

## Important Notes

### Security Considerations

⚠️ **Current Implementation:**
- Admin credentials are **hardcoded** in `Login.razor` (lines 59-60)
- User credentials are stored **in-memory** (session-based)
- User data is **lost on server restart**

### For Production:

1. **Change Admin Credentials:**
   - Update `Login.razor` to use secure authentication
   - Consider using ASP.NET Core Identity for admin users
   - Store admin credentials in database or secure configuration

2. **User Authentication:**
   - Currently uses in-memory `UserSessionService`
   - Should be migrated to database storage
   - Consider using ASP.NET Core Identity for user management

3. **Password Security:**
   - Never commit passwords to version control
   - Use User Secrets for development
   - Use environment variables or secret managers for production

---

## Troubleshooting

### "Invalid Admin credentials"
- Make sure you're using exactly: `admin` / `admin123`
- Check that Login Type is set to `Admin`

### "No user registered. Please sign up first."
- You need to register first at `/signup`
- After registration, use the email and password you provided

### "Invalid user credentials"
- Make sure you're using the exact email and password from registration
- Check that Login Type is set to `User`
- Note: User data is in-memory and will be lost on server restart

### Can't connect to database
- Verify MySQL server is running
- Check connection string in `appsettings.json`
- Ensure database and user exist (run `create_database.sql`)
- Test connection: `mysql -u fitverse_user -p fitverse_db`

---

## Summary

| Type | Username | Password | Login Type |
|------|----------|----------|------------|
| **Admin** | `admin` | `admin123` | Admin |
| **User** | (Your registered email) | (Your registered password) | User |
| **Database** | `fitverse_user` | `FitVerse@2024!` | N/A |

---

**Last Updated:** Based on current codebase configuration

