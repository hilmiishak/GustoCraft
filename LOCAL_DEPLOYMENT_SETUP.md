# Gustocraft - Local Deployment Setup Guide

## 📋 Prerequisites Checklist

Before starting, ensure you have installed:
- ✅ MySQL 8.0+ ([Download](https://dev.mysql.com/downloads/mysql/))
- ✅ Apache Tomcat 10.1+ ([Download](https://tomcat.apache.org/download-10.cgi))
- ✅ Java JDK 11+ ([Download](https://www.oracle.com/java/technologies/downloads/))
- ✅ Maven 3.8+ ([Download](https://maven.apache.org/download.cgi))
- ✅ Git ([Download](https://git-scm.com/downloads))

Verify installations:
```powershell
java -version
mvn -version
mysql --version
```

---

## 🗄️ STEP 1: Set Up MySQL Database

### 1.1 Start MySQL Server
```powershell
# Windows - MySQL as Service
net start MySQL80

# Or open MySQL Command Line Client
```

### 1.2 Login to MySQL
```powershell
mysql -u root -p
# Enter your MySQL root password
```

### 1.3 Create Database and User
```sql
-- Create database
CREATE DATABASE gustocraft CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user
CREATE USER 'gustocraft'@'localhost' IDENTIFIED BY 'GustoCraft@2025';

-- Grant privileges
GRANT ALL PRIVILEGES ON gustocraft.* TO 'gustocraft'@'localhost';
FLUSH PRIVILEGES;

-- Verify
SHOW DATABASES;
EXIT;
```

### 1.4 Import Schema and Seed Data
```powershell
# Navigate to project directory
cd c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft

# Import schema
mysql -u gustocraft -p gustocraft < database\schema.sql

# Import seed data
mysql -u gustocraft -p gustocraft < database\seed_data.sql

# Verify data
mysql -u gustocraft -p gustocraft -e "SELECT COUNT(*) as recipes FROM recipes; SELECT COUNT(*) as users FROM users;"
```

**Expected Output:**
```
recipes | 200+
users   | 30
```

---

## 🚀 STEP 2: Configure Gustocraft Project

### 2.1 Update Database Connection (if needed)
File: `src/main/java/com/gustocraft/util/DatabaseUtil.java`

Verify connection settings:
```java
private static final String URL = "jdbc:mysql://localhost:3306/gustocraft?useSSL=false&serverTimezone=UTC";
private static final String USER = "gustocraft";
private static final String PASSWORD = "GustoCraft@2025";
```

### 2.2 Configure Google Gemini API (Optional)
File: `src/main/java/com/gustocraft/service/GeminiAIService.java`

Replace with your API key:
```java
private static final String API_KEY = "YOUR_GOOGLE_GEMINI_API_KEY";
```

**Get API Key:**
1. Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
2. Click "Create API Key"
3. Copy and paste into the Java file

---

## 🏗️ STEP 3: Build Maven Project

### 3.1 Navigate to Project Directory
```powershell
cd "c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft"
```

### 3.2 Clean and Build
```powershell
# Clean previous builds
mvn clean

# Compile and package
mvn package

# This creates: target/gustocraft.war
```

**Expected Output:**
```
[INFO] BUILD SUCCESS
[INFO] Total time: XX.XXXs
```

### 3.3 Verify WAR File
```powershell
ls target/gustocraft.war
# Should show the WAR file (5-15 MB)
```

---

## 🖥️ STEP 4: Set Up Apache Tomcat 10

### 4.1 Download and Extract
1. Download Tomcat 10.1 from [Apache Tomcat](https://tomcat.apache.org/download-10.cgi)
2. Extract to a location (e.g., `C:\Apache\tomcat-10.1`)
3. Note the installation path for next steps

### 4.2 Set CATALINA_HOME Environment Variable
```powershell
# Open System Environment Variables
# Set CATALINA_HOME = C:\Apache\tomcat-10.1
# (Replace with your Tomcat installation path)

# Verify in PowerShell
echo $env:CATALINA_HOME
```

### 4.3 Configure Tomcat Manager (Optional)
File: `CATALINA_HOME\conf\tomcat-users.xml`

Add before `</tomcat-users>`:
```xml
<user username="admin" password="admin123" roles="manager-gui,manager-script"/>
```

---

## 📦 STEP 5: Deploy WAR to Tomcat

### 5.1 Copy WAR File
```powershell
# Copy built WAR to Tomcat
Copy-Item `
  "target/gustocraft.war" `
  "C:\Apache\tomcat-10.1\webapps\gustocraft.war"

# Verify copy
ls "C:\Apache\tomcat-10.1\webapps\gustocraft.war"
```

### 5.2 Start Tomcat Server
```powershell
# Navigate to Tomcat bin directory
cd C:\Apache\tomcat-10.1\bin

# Start Tomcat
.\startup.bat

# Or in PowerShell
.\startup.bat | Out-Host
```

**Expected Output:**
```
Using CATALINA_BASE: C:\Apache\tomcat-10.1
Using CATALINA_HOME: C:\Apache\tomcat-10.1
Using CATALINA_TMPDIR: C:\Apache\tomcat-10.1\temp
Using JRE_HOME: C:\Program Files\Java\jdk-11.0.X
Tomcat started.
```

### 5.3 Wait for Deployment
```powershell
# Wait 30-60 seconds for Tomcat to start and deploy the WAR
# You'll see logs like:
# [INFO] Deploying web application archive gustocraft.war
```

### 5.4 Verify Tomcat is Running
```powershell
# Check if port 8080 is listening
netstat -ano | findstr ":8080"

# Or check Tomcat logs
type "C:\Apache\tomcat-10.1\logs\catalina.log"
```

---

## ✅ STEP 6: Access Application

### 6.1 Open in Browser
```
http://localhost:8080/gustocraft/
```

### 6.2 Expected Home Page
- Gustocraft logo and navbar should load
- Featured recipes section visible
- No errors in browser console

### 6.3 Test Database Connection
Visit: `http://localhost:8080/gustocraft/views/search.jsp`
- Should load search page
- Try searching for recipes
- If works, database connection is good ✅

---

## 🧪 STEP 7: Basic Functionality Testing

### 7.1 User Registration
1. Click "Register" button
2. Fill form with test data:
   ```
   Username: testuser
   Email: test@example.com
   First Name: Test
   Last Name: User
   Password: TestPass123!
   ```
3. Click "Register"
4. Should redirect to login page ✅

### 7.2 User Login
1. Go to `http://localhost:8080/gustocraft/views/login.jsp`
2. Login with existing user from seed data:
   ```
   Username: john_doe
   Password: (from seed data)
   ```
   Or use test user just created
3. Should redirect to dashboard ✅

### 7.3 Search Recipes
1. Click "Search" in navbar
2. Try searching by ingredients:
   - Select "tomato", "garlic", "pasta"
   - Click "Search by Ingredients"
3. Should show matching recipes ✅

### 7.4 View Recipe Details
1. Click on any recipe card
2. Should show:
   - Recipe name, image, ingredients
   - Instructions, reviews, ratings
   - "Add to Favorites" button ✅

### 7.5 AI Chatbot
1. Click "Chat" in navbar
2. Type a message like "I have tomato and garlic"
3. Should get AI response (if API key configured) ✅

### 7.6 Favorites
1. Add recipe to favorites
2. Go to "Favorites" page
3. Should show saved recipe ✅

### 7.7 Dashboard
1. Click "Dashboard"
2. Should show user statistics and recent recipes ✅

### 7.8 Profile
1. Click "Profile"
2. Should show user info and settings ✅

---

## 🐛 Troubleshooting

### Issue: Tomcat won't start
```powershell
# Check if port 8080 is in use
netstat -ano | findstr ":8080"

# Kill process on port 8080 (replace PID)
taskkill /PID <PID> /F

# Try starting again
C:\Apache\tomcat-10.1\bin\startup.bat
```

### Issue: "Cannot find database" error
```powershell
# Verify MySQL is running
Get-Service MySQL80 | Format-List

# Check connection
mysql -u gustocraft -p gustocraft -e "SELECT 1;"

# Verify database exists
mysql -u gustocraft -p gustocraft -e "SHOW TABLES;"
```

### Issue: "404 - Resource not found"
```
Solution: 
1. Ensure WAR was deployed to: C:\Apache\tomcat-10.1\webapps\gustocraft\
2. Check Tomcat logs: C:\Apache\tomcat-10.1\logs\catalina.log
3. Restart Tomcat: shutdown.bat then startup.bat
```

### Issue: JSP pages showing raw code
```
Solution:
1. Clear Tomcat work directory: C:\Apache\tomcat-10.1\work\
2. Delete WAR and folder: C:\Apache\tomcat-10.1\webapps\gustocraft*
3. Redeploy WAR file
4. Restart Tomcat
```

### Issue: Database connection fails
```
Errors to check:
- "Access denied for user 'gustocraft'@'localhost'"
  → Check password in DatabaseUtil.java
  
- "Unknown database 'gustocraft'"
  → Run: mysql -u gustocraft -p gustocraft < database\schema.sql
  
- "Cannot reach server at 3306"
  → Start MySQL: net start MySQL80
```

### Issue: "No suitable driver found"
```powershell
# Ensure MySQL JDBC driver is in pom.xml
# Run Maven clean and rebuild
mvn clean package
```

---

## 📊 Performance Verification

### Check Startup Time
```powershell
# Monitor Tomcat logs
Get-Content "C:\Apache\tomcat-10.1\logs\catalina.log" -Wait
```

Expected: Application should be ready within 30-60 seconds

### Check Database Performance
```sql
-- Login to MySQL
mysql -u gustocraft -p gustocraft

-- Check query performance
SELECT COUNT(*) FROM recipes;
SELECT AVG(prep_time) FROM recipes;
```

### Test API Endpoints
```powershell
# Using PowerShell
$headers = @{
    "Content-Type" = "application/json"
}

# Test search endpoint
Invoke-WebRequest `
  -Uri "http://localhost:8080/gustocraft/search/byText?query=pasta" `
  -Method GET `
  -Headers $headers
```

---

## 🛑 Stopping Services

### Stop Tomcat
```powershell
cd C:\Apache\tomcat-10.1\bin
.\shutdown.bat

# Or via PowerShell
taskkill /IM java.exe /F
```

### Stop MySQL
```powershell
net stop MySQL80

# Or from MySQL Command Line
mysql -u root -p
mysql> SHUTDOWN;
```

---

## 🎯 Next Steps After Deployment

1. **Configure Google Gemini API** (if you want AI features)
   - Get API key from https://makersuite.google.com/app/apikey
   - Update `GeminiAIService.java`

2. **Customize Styling**
   - Edit `assets/css/style.css` for brand colors
   - Update navbar, buttons, colors as desired

3. **Test All Features**
   - Go through all 10 pages
   - Test all user flows
   - Verify responsive design on mobile

4. **Load Testing** (Optional)
   - Use Apache JMeter to test concurrent users
   - Monitor memory and CPU usage

5. **Production Deployment**
   - Set up HTTPS/SSL certificate
   - Configure firewall rules
   - Set up database backups
   - Configure logging and monitoring

---

## 📞 Support & Debugging

### Enable Debug Logging
File: `src/main/resources/logback.xml`
```xml
<root level="DEBUG">
    <appender-ref ref="FILE"/>
    <appender-ref ref="CONSOLE"/>
</root>
```

### View Tomcat Logs
```powershell
# Real-time monitoring
Get-Content "C:\Apache\tomcat-10.1\logs\catalina.log" -Wait

# Search for errors
Select-String -Path "C:\Apache\tomcat-10.1\logs\catalina.log" -Pattern "ERROR|Exception"
```

### Browser Developer Tools
- Press F12 in browser
- Check Console tab for JavaScript errors
- Check Network tab for failed requests

---

## ✨ Success Checklist

- [x] MySQL database created and populated with seed data
- [x] Tomcat server installed and configured
- [x] Maven project built successfully
- [x] WAR file deployed to Tomcat
- [x] Application accessible at http://localhost:8080/gustocraft/
- [x] Database connection working
- [x] User registration/login tested
- [x] Recipe search working
- [x] Favorites feature working
- [x] Dashboard displaying correctly
- [x] All 10 JSP pages loading

**🎉 Congratulations! Your Gustocraft application is running locally!**
