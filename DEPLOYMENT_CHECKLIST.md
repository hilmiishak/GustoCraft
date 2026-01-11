# Gustocraft - Quick Deployment Checklist

## ✅ Pre-Deployment Checklist

### Required Software
- [ ] MySQL 8.0+ installed and running
  - Verify: `mysql --version`
  - Service status: `net start MySQL80`

- [ ] Apache Tomcat 10.1+ installed
  - Location: `C:\Apache\tomcat-10.1` (or custom)
  - Verify: Check `bin/catalina.bat` exists

- [ ] Java JDK 11+ installed
  - Verify: `java -version` (should show Java 11+)
  - Set JAVA_HOME environment variable

- [ ] Maven 3.8+ installed
  - Verify: `mvn -version`
  - Set M2_HOME environment variable

- [ ] Git installed (for version control)
  - Verify: `git --version`

---

## 🗄️ Database Setup Checklist

### Create Database
- [ ] MySQL service running
- [ ] Connected as root user
- [ ] Created `gustocraft` database
- [ ] Created `gustocraft` user with password `GustoCraft@2025`
- [ ] Granted all privileges to gustocraft user

### Import Data
- [ ] Schema imported from `database/schema.sql`
  - Command: `mysql -u gustocraft -p gustocraft < database/schema.sql`
  
- [ ] Seed data imported from `database/seed_data.sql`
  - Command: `mysql -u gustocraft -p gustocraft < database/seed_data.sql`

### Verify Data
- [ ] Tables created (12 total)
  - `users`, `recipes`, `ingredients`, `reviews`, etc.
  
- [ ] Seed data loaded
  - Users: ~30 records
  - Recipes: ~200+ records
  - Ingredients: ~100+ records

---

## 🔧 Project Configuration Checklist

### Database Connection
- [ ] File: `src/main/java/com/gustocraft/util/DatabaseUtil.java`
  - [ ] URL: `jdbc:mysql://localhost:3306/gustocraft?useSSL=false&serverTimezone=UTC`
  - [ ] User: `gustocraft`
  - [ ] Password: `GustoCraft@2025`

### Google Gemini API (Optional)
- [ ] File: `src/main/java/com/gustocraft/service/GeminiAIService.java`
  - [ ] API Key configured (or leave for now)
  - [ ] API endpoint URL configured

### Logging (Optional)
- [ ] File: `src/main/resources/logback.xml`
  - [ ] Log level set appropriately
  - [ ] Log files path configured

---

## 🏗️ Build Checklist

### Maven Build
- [ ] Navigated to project root directory
  - Path: `C:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft`

- [ ] Ran `mvn clean`
  - Cleared previous builds

- [ ] Ran `mvn package`
  - BUILD SUCCESS message shown
  - No compilation errors

- [ ] WAR file created
  - Location: `target/gustocraft.war`
  - Size: 5-15 MB

### Verify Build Artifacts
- [ ] Classes compiled to `target/classes/`
- [ ] JAR dependencies in `target/dependency/`
- [ ] Web content in `target/gustocraft/`

---

## 🚀 Tomcat Deployment Checklist

### Set Environment Variables
- [ ] CATALINA_HOME set
  - Value: `C:\Apache\tomcat-10.1` (or custom path)
  - Verify: `echo %CATALINA_HOME%`

- [ ] JAVA_HOME set
  - Value: `C:\Program Files\Java\jdk-11.x.x` (or custom)
  - Verify: `echo %JAVA_HOME%`

### Deploy WAR
- [ ] WAR file copied to Tomcat
  - From: `target/gustocraft.war`
  - To: `C:\Apache\tomcat-10.1\webapps\gustocraft.war`

- [ ] Alternative: Use Tomcat Manager
  - URL: `http://localhost:8080/manager/html`
  - Upload WAR through web interface

### Start Tomcat
- [ ] Navigated to `C:\Apache\tomcat-10.1\bin\`
- [ ] Ran `startup.bat`
- [ ] Waited 30-60 seconds for startup
- [ ] No error messages in logs

### Verify Tomcat Running
- [ ] Port 8080 listening
  - Command: `netstat -ano | findstr ":8080"`
  
- [ ] Tomcat logs show success
  - File: `C:\Apache\tomcat-10.1\logs\catalina.log`
  - Look for: `Server startup in X ms`

---

## 🌐 Application Access Checklist

### Access Homepage
- [ ] URL: `http://localhost:8080/gustocraft/`
- [ ] Page loads without errors
- [ ] Navbar visible with all menu items
- [ ] Featured recipes section displays

### Check Logs for Errors
- [ ] No 404 errors in browser console
- [ ] No SQL errors in Tomcat logs
- [ ] No JavaScript errors (F12 → Console tab)

### Verify Database Connection
- [ ] Search page loads: `http://localhost:8080/gustocraft/views/search.jsp`
- [ ] Search returns results (if recipes exist)
- [ ] No "Cannot connect to database" errors

---

## 🧪 Feature Testing Checklist

### User Management
- [ ] **Registration**
  - [ ] Form displays correctly
  - [ ] Validation works (password strength, etc.)
  - [ ] New user created successfully
  - [ ] Can login with new account

- [ ] **Login**
  - [ ] Login form displays
  - [ ] Authentication works
  - [ ] Session created and maintained
  - [ ] Logout clears session

- [ ] **Profile**
  - [ ] User info displays correctly
  - [ ] Can update profile information
  - [ ] Can change password
  - [ ] Preferences save correctly

### Recipe Features
- [ ] **Search**
  - [ ] Search by ingredients works
  - [ ] Search by name works
  - [ ] Results display correctly
  - [ ] Autocomplete suggests ingredients

- [ ] **View Recipe**
  - [ ] Recipe details load
  - [ ] Ingredients list displays
  - [ ] Instructions visible
  - [ ] Reviews and ratings show

- [ ] **Favorites**
  - [ ] Can add recipe to favorites
  - [ ] Favorites page shows saved recipes
  - [ ] Can remove from favorites
  - [ ] Favorites persist across sessions

### AI Features
- [ ] **Chatbot** (if API key configured)
  - [ ] Chat interface loads
  - [ ] Can send messages
  - [ ] Receives responses from AI
  - [ ] Quick actions work

### Dashboard
- [ ] **Statistics Display**
  - [ ] User stats visible
  - [ ] Recent recipes shown
  - [ ] Recommended recipes displayed

---

## 📊 Performance Checks

### Startup Performance
- [ ] Tomcat starts in < 2 minutes
- [ ] Application accessible within 1 minute of Tomcat start
- [ ] Initial page load < 3 seconds

### Database Performance
- [ ] Search queries return < 2 seconds
- [ ] Recipe detail loads < 1 second
- [ ] Dashboard loads < 2 seconds

### Responsive Design
- [ ] [ ] Desktop view (1920x1080) - responsive
- [ ] [ ] Tablet view (768x1024) - responsive
- [ ] [ ] Mobile view (375x667) - responsive
- [ ] Use browser DevTools to test (F12 → Device toolbar)

---

## 🐛 Troubleshooting Checklist

### If Application Won't Load
- [ ] Check MySQL is running: `net start MySQL80`
- [ ] Check Tomcat logs: `C:\Apache\tomcat-10.1\logs\catalina.log`
- [ ] Check browser console (F12) for errors
- [ ] Restart Tomcat: `shutdown.bat` then `startup.bat`

### If Database Connection Fails
- [ ] Verify MySQL service running
- [ ] Check connection string in `DatabaseUtil.java`
- [ ] Verify database user `gustocraft` exists
- [ ] Test connection: `mysql -u gustocraft -p gustocraft -e "SELECT 1;"`

### If WAR Won't Deploy
- [ ] Check WAR file exists: `C:\Apache\tomcat-10.1\webapps\gustocraft.war`
- [ ] Clear work directory: `C:\Apache\tomcat-10.1\work\`
- [ ] Restart Tomcat
- [ ] Check disk space available

### If Pages Show Raw JSP Code
- [ ] Verify JSP servlet mapping in `web.xml`
- [ ] Restart Tomcat
- [ ] Check Java version (must be 11+)

---

## 🎯 Final Verification

### Application Ready When:
- [x] All 10 JSP pages load without errors
- [x] Database connection confirmed
- [x] User registration/login works
- [x] Search functionality works
- [x] Favorites can be saved
- [x] Dashboard displays user data
- [x] No errors in browser console
- [x] No errors in Tomcat logs
- [x] Responsive design verified

---

## 📈 Next Steps After Verification

1. **API Key Configuration**
   - [ ] Get Google Gemini API key
   - [ ] Configure in `GeminiAIService.java`
   - [ ] Test chatbot functionality

2. **Customization**
   - [ ] Update brand colors in `style.css`
   - [ ] Customize logo and images
   - [ ] Adjust responsive breakpoints if needed

3. **Security Hardening**
   - [ ] Enable HTTPS in Tomcat
   - [ ] Configure CORS headers
   - [ ] Set security headers
   - [ ] Configure session timeout

4. **Production Deployment**
   - [ ] Set up on production server
   - [ ] Configure SSL/TLS certificates
   - [ ] Set up database backups
   - [ ] Configure monitoring and alerts
   - [ ] Set up log aggregation

---

## 💾 Backup & Recovery

### Before Going to Production
- [ ] Backup database: `mysqldump -u gustocraft -p gustocraft > backup.sql`
- [ ] Backup Tomcat configuration
- [ ] Backup application source code
- [ ] Document all configuration changes

### Restore if Needed
```powershell
mysql -u gustocraft -p gustocraft < backup.sql
```

---

**✅ Use this checklist to track your deployment progress!**
