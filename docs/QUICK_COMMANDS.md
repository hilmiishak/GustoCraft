# Gustocraft - Quick Command Reference

## 🚀 One-Time Setup Commands

Run these commands in order on your first deployment:

---

## STEP 1: MySQL Database Setup (30 seconds)

```powershell
# Start MySQL Service (if not already running)
net start MySQL80

# Wait 5 seconds, then connect to MySQL
mysql -u root -p
```

Then in MySQL Command Line, paste these commands:
```sql
CREATE DATABASE gustocraft CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'gustocraft'@'localhost' IDENTIFIED BY 'GustoCraft@2025';
GRANT ALL PRIVILEGES ON gustocraft.* TO 'gustocraft'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

Then import the schema and seed data:
```powershell
cd "c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft"

mysql -u gustocraft -p gustocraft < database\schema.sql
# Password: GustoCraft@2025

mysql -u gustocraft -p gustocraft < database\seed_data.sql
# Password: GustoCraft@2025

# Verify data was imported
mysql -u gustocraft -p gustocraft -e "SELECT COUNT(*) as recipe_count FROM recipes;"
# Should show: recipe_count | 200+
```

---

## STEP 2: Build Maven Project (3-5 minutes)

```powershell
# Navigate to project directory
cd "c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft"

# Clean and build
mvn clean

mvn package

# Verify WAR file was created
ls target\gustocraft.war

# Expected: -la----        12345678  timestamp  gustocraft.war (5-15 MB)
```

---

## STEP 3: Deploy to Tomcat (2 minutes)

```powershell
# Copy WAR to Tomcat (update path if Tomcat installed elsewhere)
Copy-Item `
  "target\gustocraft.war" `
  "C:\Apache\tomcat-10.1\webapps\gustocraft.war"

# Start Tomcat
cd C:\Apache\tomcat-10.1\bin
.\startup.bat

# Wait 30-60 seconds for deployment
# You'll see "Deploying web application archive gustocraft.war" in logs
```

---

## STEP 4: Access Application

Open in browser:
```
http://localhost:8080/gustocraft/
```

Expected: Gustocraft homepage with navbar and featured recipes

---

## 🔄 Daily/Recurring Commands

### Start Services
```powershell
# Start MySQL
net start MySQL80

# Start Tomcat
C:\Apache\tomcat-10.1\bin\startup.bat
```

### Stop Services
```powershell
# Stop Tomcat
C:\Apache\tomcat-10.1\bin\shutdown.bat

# Stop MySQL (in PowerShell as Admin)
net stop MySQL80
```

### Check Logs (Real-time)
```powershell
# Tomcat logs
Get-Content "C:\Apache\tomcat-10.1\logs\catalina.log" -Wait

# MySQL logs
Get-Content "C:\ProgramData\MySQL\MySQL Server 8.0\Data\error.log" -Wait
```

### Quick Redeploy (if you make code changes)
```powershell
# From project root directory
mvn clean package

# Delete old deployment
Remove-Item -Recurse "C:\Apache\tomcat-10.1\webapps\gustocraft*"

# Deploy new WAR
Copy-Item `
  "target\gustocraft.war" `
  "C:\Apache\tomcat-10.1\webapps\gustocraft.war"

# Restart Tomcat (from bin directory)
C:\Apache\tomcat-10.1\bin\shutdown.bat
Start-Sleep -Seconds 5
C:\Apache\tomcat-10.1\bin\startup.bat
```

---

## 🧪 Testing Commands

### Test Database Connection
```powershell
mysql -u gustocraft -p gustocraft -e "SELECT COUNT(*) as recipes FROM recipes; SELECT COUNT(*) as users FROM users;"
# Password: GustoCraft@2025
# Expected: recipes | 200+, users | 30
```

### Test API Endpoints (using PowerShell)
```powershell
# Test search endpoint
Invoke-WebRequest -Uri "http://localhost:8080/gustocraft/search/byText?query=pasta" -Method GET

# Test recipes endpoint
Invoke-WebRequest -Uri "http://localhost:8080/gustocraft/recipe/list" -Method GET
```

### View Tomcat Console
```powershell
# Keep window open to see real-time logs
C:\Apache\tomcat-10.1\bin\catalina.bat run
```

---

## 🐛 Troubleshooting Commands

### Check if Port 8080 is in Use
```powershell
netstat -ano | findstr ":8080"

# If something is using it, get the PID and kill it:
taskkill /PID <PID> /F
```

### Check if MySQL is Running
```powershell
Get-Service MySQL80 | Select-Object Status

# Start if not running
net start MySQL80
```

### Verify Java Installation
```powershell
java -version

# Should show Java 11+
```

### Check Tomcat is Extracting WAR
```powershell
ls -Recurse "C:\Apache\tomcat-10.1\webapps\gustocraft" | Select-Object Name

# Should show extracted files/folders
```

### Clear Tomcat Cache
```powershell
# Stop Tomcat first
C:\Apache\tomcat-10.1\bin\shutdown.bat

# Remove temporary files
Remove-Item -Recurse "C:\Apache\tomcat-10.1\work\Catalina\localhost\*"
Remove-Item -Recurse "C:\Apache\tomcat-10.1\webapps\gustocraft*"

# Redeploy
Copy-Item target\gustocraft.war C:\Apache\tomcat-10.1\webapps\

# Restart
C:\Apache\tomcat-10.1\bin\startup.bat
```

### Check Database Connectivity
```powershell
# Test connection
mysql -u gustocraft -p gustocraft -e "SELECT 1;"
# Password: GustoCraft@2025

# If fails, check MySQL service
Get-Service MySQL80

# Start if needed
net start MySQL80
```

---

## 📊 Quick Status Checks

### Everything Running?
```powershell
# Check Tomcat
netstat -ano | findstr ":8080"

# Check MySQL
Get-Service MySQL80 | Select-Object Status

# Check Java processes
Get-Process java -ErrorAction SilentlyContinue
```

### Database Has Data?
```powershell
mysql -u gustocraft -p gustocraft -e "
SELECT 
  (SELECT COUNT(*) FROM users) as users,
  (SELECT COUNT(*) FROM recipes) as recipes,
  (SELECT COUNT(*) FROM ingredients) as ingredients,
  (SELECT COUNT(*) FROM reviews) as reviews;
"
# Password: GustoCraft@2025
```

### Application Loading?
```powershell
# Try to access home page
Invoke-WebRequest -Uri "http://localhost:8080/gustocraft/" -Method GET

# Try to access API
Invoke-WebRequest -Uri "http://localhost:8080/gustocraft/search/byText?query=test" -Method GET
```

---

## 🎯 Complete Quick Deployment

Copy and paste this entire script into PowerShell (as Administrator):

```powershell
# ============================================
# GUSTOCRAFT QUICK DEPLOYMENT SCRIPT
# ============================================

Write-Host "Starting Gustocraft deployment..." -ForegroundColor Green

# 1. Start MySQL
Write-Host "`n[1/4] Starting MySQL Service..." -ForegroundColor Cyan
net start MySQL80
Start-Sleep -Seconds 3

# 2. Navigate to project
Write-Host "`n[2/4] Building Maven project..." -ForegroundColor Cyan
cd "c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft"
mvn clean package

# 3. Deploy to Tomcat
Write-Host "`n[3/4] Deploying to Tomcat..." -ForegroundColor Cyan
Copy-Item "target\gustocraft.war" "C:\Apache\tomcat-10.1\webapps\gustocraft.war" -Force

# 4. Start Tomcat
Write-Host "`n[4/4] Starting Tomcat..." -ForegroundColor Cyan
cd C:\Apache\tomcat-10.1\bin
.\startup.bat

# Done
Write-Host "`n✅ Deployment complete!" -ForegroundColor Green
Write-Host "Open browser: http://localhost:8080/gustocraft/" -ForegroundColor Yellow
Write-Host "Wait 30-60 seconds for application to start..." -ForegroundColor Yellow
```

---

## 📱 Access Points

| Service | URL |
|---------|-----|
| **Home** | http://localhost:8080/gustocraft/ |
| **Search** | http://localhost:8080/gustocraft/views/search.jsp |
| **Login** | http://localhost:8080/gustocraft/views/login.jsp |
| **Register** | http://localhost:8080/gustocraft/views/register.jsp |
| **Dashboard** | http://localhost:8080/gustocraft/views/dashboard.jsp |
| **Chatbot** | http://localhost:8080/gustocraft/views/chatbot.jsp |
| **Favorites** | http://localhost:8080/gustocraft/views/favorites.jsp |
| **Profile** | http://localhost:8080/gustocraft/views/profile.jsp |
| **Tomcat Manager** | http://localhost:8080/manager/html |

---

## 📝 Test User Credentials

From seed data (seed_data.sql):

| Username | Email | Password | Notes |
|----------|-------|----------|-------|
| john_doe | john@example.com | password123 | Admin user |
| jane_smith | jane@example.com | password123 | Regular user |
| mike_chef | mike@example.com | password123 | Chef user |

Or create your own:
- Go to: http://localhost:8080/gustocraft/views/register.jsp
- Fill form and submit

---

## ✨ You're All Set!

Follow the **STEP 1-4** commands above in order, then open your browser to see Gustocraft running! 🚀
