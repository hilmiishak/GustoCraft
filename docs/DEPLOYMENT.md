# 🚀 Gustocraft Deployment & Implementation Guide

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Database Setup](#database-setup)
3. [Project Build](#project-build)
4. [Tomcat Deployment](#tomcat-deployment)
5. [Configuration](#configuration)
6. [Testing Guide](#testing-guide)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### System Requirements
- **Operating System**: Windows 10+, macOS, or Linux
- **RAM**: Minimum 4GB (8GB recommended)
- **Disk Space**: 2GB free space
- **Network**: Internet connection for Gemini API

### Required Software
1. **Java Development Kit (JDK) 11+**
   ```bash
   # Verify installation
   java -version
   javac -version
   ```

2. **Apache Maven 3.6+**
   ```bash
   # Verify installation
   mvn -version
   ```

3. **Apache Tomcat 10.x**
   - Download from: https://tomcat.apache.org/
   - Extract to a suitable directory (e.g., `C:\tomcat`)

4. **MySQL Server 8.0+**
   - Download from: https://dev.mysql.com/downloads/mysql/
   - Install and note the root password

5. **MySQL Workbench** (Optional, for database management)

### IDE Recommendation
- **IntelliJ IDEA** (Community or Ultimate)
- **Eclipse IDE for Java EE Developers**
- **VS Code** with Java extensions

---

## Database Setup

### Step 1: Create Database and Tables

```bash
# Connect to MySQL
mysql -u root -p

# Create and populate database
mysql -u root -p < database/schema.sql
mysql -u root -p gustocraft_db < database/seed_data.sql
```

### Step 2: Verify Database

```sql
-- Login to MySQL
mysql -u root -p

-- Select database
USE gustocraft_db;

-- Verify tables
SHOW TABLES;

-- Check data
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_recipes FROM recipes;
SELECT COUNT(*) as total_ingredients FROM ingredients;
```

### Step 3: Configure Database Connection

Update [src/main/java/com/gustocraft/util/DatabaseUtil.java](src/main/java/com/gustocraft/util/DatabaseUtil.java):

```java
private static final String DB_USER = "root";  // Your MySQL username
private static final String DB_PASSWORD = "";   // Your MySQL password
```

---

## Project Build

### Step 1: Clone/Extract Project

```bash
cd /path/to/gustocraft
```

### Step 2: Build with Maven

```bash
# Clean and build
mvn clean package

# This creates: target/gustocraft.war
```

### Step 3: Verify Build

```bash
# Check if WAR file exists
ls -la target/gustocraft.war
```

---

## Tomcat Deployment

### Option A: Manual Deployment

1. **Copy WAR file**
   ```bash
   # Windows
   copy target\gustocraft.war "C:\tomcat\webapps\"
   
   # Linux/Mac
   cp target/gustocraft.war /path/to/tomcat/webapps/
   ```

2. **Start Tomcat**
   ```bash
   # Windows
   C:\tomcat\bin\startup.bat
   
   # Linux/Mac
   /path/to/tomcat/bin/startup.sh
   ```

3. **Check Logs**
   ```bash
   # Windows
   type C:\tomcat\logs\catalina.out
   
   # Linux/Mac
   tail -f /path/to/tomcat/logs/catalina.out
   ```

4. **Access Application**
   - Open browser: `http://localhost:8080/gustocraft/`

### Option B: Maven Deployment

Configure Tomcat credentials in `~/.m2/settings.xml`:

```xml
<servers>
    <server>
        <id>TomcatServer</id>
        <username>admin</username>
        <password>admin</password>
    </server>
</servers>
```

Deploy with Maven:
```bash
mvn tomcat7:deploy
# Or redeploy if already deployed:
mvn tomcat7:redeploy
```

### Stopping Tomcat

```bash
# Windows
C:\tomcat\bin\shutdown.bat

# Linux/Mac
/path/to/tomcat/bin/shutdown.sh
```

---

## Configuration

### Gemini AI API Setup

1. **Get Gemini API Key**
   - Visit: https://ai.google.dev/
   - Click "Get API Key"
   - Create new API key for Gustocraft

2. **Set Environment Variable**
   ```bash
   # Windows (PowerShell)
   $env:GEMINI_API_KEY = "your-api-key-here"
   
   # Linux/Mac
   export GEMINI_API_KEY="your-api-key-here"
   ```

3. **Verify Configuration**
   - The [GeminiAIService](src/main/java/com/gustocraft/service/GeminiAIService.java) will read from environment variable
   - If not found, chatbot will show fallback message

### Application Configuration

Edit `src/main/webapp/WEB-INF/web.xml` if needed:
- Session timeout: Default 30 minutes
- Error pages: Already configured
- MIME types: Bootstrap 5 already configured

---

## Testing Guide

### Test Users (Pre-seeded in Database)

```
Username: john_cook
Email: john@email.com
Password: Password123!

Username: admin_chef
Email: admin@gustocraft.com
Password: Password123!
(Role: ADMIN)
```

### Manual Testing Checklist

#### 1. Authentication
- [ ] Register new user
- [ ] Login with valid credentials
- [ ] Logout functionality
- [ ] Session timeout after 30 minutes

#### 2. Recipe Search
- [ ] Search recipes by title
- [ ] Filter by ingredients
- [ ] Filter by dietary requirements
- [ ] Search results display correctly

#### 3. Recipe Details
- [ ] View recipe information
- [ ] Display ingredients correctly
- [ ] Show cooking instructions
- [ ] View reviews and ratings

#### 4. Favorites
- [ ] Add recipe to favorites
- [ ] Remove from favorites
- [ ] View favorites list
- [ ] Favorites persist after logout

#### 5. Reviews
- [ ] Add review with rating
- [ ] Prevent duplicate reviews
- [ ] Display reviews on recipe page
- [ ] Show average rating

#### 6. AI Chatbot
- [ ] Send chat message
- [ ] Get recipe suggestions
- [ ] Request cooking guidance
- [ ] Ask for substitutions

### Unit Testing

```bash
# Run tests
mvn test

# Run specific test
mvn test -Dtest=UserDAOTest
```

---

## Performance Optimization

### Database Indexing

Indexes are already created in schema.sql for:
- `users.email`, `users.username`, `users.role`
- `recipes.title`, `recipes.category_id`, `recipes.difficulty`
- `recipe_ingredients.recipe_id`, `recipe_ingredients.ingredient_id`
- `favorites.user_id`, `reviews.recipe_id`

### Caching Strategy

For production deployment, consider:
- Query caching for popular recipes
- Session caching
- Ingredient list caching

### Connection Pooling

Current implementation uses basic JDBC. For production:
- Consider adding HikariCP
- Configure connection pool size (default 10)

---

## Measuring Success (4.2/5 Target Rating)

### Metrics to Track

1. **User Satisfaction Survey**
   - Email users after 10 recipes viewed
   - Ask: "How satisfied are you with recommendations? (1-5)"
   - Target: Average ≥ 4.2

2. **Key Performance Indicators (KPIs)**
   - **Recipe Match Accuracy**: % of recipes with >50% ingredient match
   - **User Engagement**: Average recipes viewed per session
   - **Repeat Usage**: % of users returning within 7 days
   - **Review Count**: Total reviews / total recipes viewed

3. **Recommendation Quality**
   - % of recipes tried by users
   - Average rating of recommended recipes
   - Click-through rate on recommendations

### Testing with 30 Users

**Phase 1: Internal Testing (Week 1)**
- Test with development team + 5 testers
- Focus: Bug fixes, UX improvements

**Phase 2: Beta Testing (Weeks 2-3)**
- 20 beta testers
- Track: Feature usage, bugs, feedback
- Collect satisfaction scores

**Phase 3: Final Testing (Week 4)**
- Full 30 users
- Extended testing period
- Comprehensive feedback collection

---

## Project Structure

```
gustocraft/
├── src/
│   ├── main/
│   │   ├── java/com/gustocraft/
│   │   │   ├── model/           # Data models (POJOs)
│   │   │   ├── dao/             # Data access objects
│   │   │   ├── service/         # Business logic & AI
│   │   │   ├── servlet/         # Controllers
│   │   │   └── util/            # Utilities
│   │   ├── webapp/
│   │   │   ├── views/           # JSP pages
│   │   │   ├── assets/
│   │   │   │   ├── css/
│   │   │   │   ├── js/
│   │   │   │   └── images/
│   │   │   └── WEB-INF/
│   │   │       └── web.xml
│   │   └── resources/
│   └── test/
├── database/
│   ├── schema.sql               # Database schema
│   └── seed_data.sql            # Sample data
├── docs/
│   ├── ARCHITECTURE.md          # System design
│   └── DEPLOYMENT.md            # This file
├── pom.xml                      # Maven configuration
└── README.md
```

---

## Troubleshooting

### Common Issues

#### 1. Database Connection Failed
```
Error: "No database connection"
Solution:
  1. Verify MySQL is running
  2. Check credentials in DatabaseUtil.java
  3. Verify gustocraft_db exists: mysql -u root -p -e "SHOW DATABASES;"
```

#### 2. Tomcat Port Already in Use
```
Error: "Address already in use: bind"
Solution:
  1. Change Tomcat port in $TOMCAT_HOME/conf/server.xml (line ~70)
  2. Or kill process using port 8080:
     - Windows: netstat -ano | findstr :8080
     - Linux: lsof -i :8080 | kill
```

#### 3. Maven Build Fails
```
Error: "COMPILATION ERROR"
Solution:
  1. Check Java version: java -version (must be 11+)
  2. Update Maven: mvn --version
  3. Clean cache: mvn clean
  4. Rebuild: mvn clean package
```

#### 4. Gemini API Not Working
```
Error: "AI assistant unavailable"
Solution:
  1. Verify API key is set: echo %GEMINI_API_KEY%
  2. Check API key is valid at https://ai.google.dev/
  3. Verify internet connection
  4. Check Tomcat logs for errors
```

#### 5. JSP Pages Not Rendering
```
Error: "404 Page Not Found"
Solution:
  1. Verify JSP files are in src/main/webapp/views/
  2. Check servlet URL mappings in @WebServlet annotations
  3. Verify web.xml has correct configuration
  4. Check Tomcat logs
```

---

## Production Deployment Checklist

- [ ] Set strong database password
- [ ] Configure Gemini API key
- [ ] Enable HTTPS/SSL
- [ ] Set session timeout appropriately
- [ ] Configure logging level
- [ ] Enable database backups
- [ ] Set up error monitoring
- [ ] Configure email for notifications
- [ ] Test all features with real data
- [ ] Performance test with 30+ concurrent users
- [ ] Security audit (SQL injection, XSS)
- [ ] Load testing

---

## Support & Documentation

- **API Documentation**: See [ARCHITECTURE.md](docs/ARCHITECTURE.md)
- **Code Comments**: Extensive JavaDoc in all classes
- **Sample Data**: 200+ recipes in seed_data.sql
- **Database Queries**: Optimized with proper indexing

---

## Performance Benchmarks

**Expected Performance:**
- Homepage load: < 500ms
- Recipe search: < 1s (50 results)
- Ingredient recommendations: < 2s
- AI chatbot response: < 5s
- Database query: < 100ms (with index)

---

## Version History

- **v1.0.0** (January 2026)
  - Initial release
  - Core features: Search, recommendations, AI chatbot
  - 200+ recipes, 30 users capacity
  - Gemini AI integration

---

For additional support, refer to:
- [ARCHITECTURE.md](docs/ARCHITECTURE.md) - System design details
- [Code README](README.md) - General information
- Inline code documentation and comments

