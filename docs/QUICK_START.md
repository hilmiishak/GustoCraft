# 📚 Gustocraft Quick Reference Guide

## 🚀 Get Started in 5 Minutes

### 1. Prerequisites Check
```bash
java -version          # Must be 11+
mvn -version          # Must be 3.6+
mysql --version       # Must be 8.0+
```

### 2. Database Setup
```bash
# Import schema and seed data
mysql -u root -p < database/schema.sql
mysql -u root -p gustocraft_db < database/seed_data.sql
```

### 3. Configure & Build
```bash
# Update DatabaseUtil.java with your credentials
# Set Gemini API key
setx GEMINI_API_KEY "your-key-here"

# Build project
mvn clean package
```

### 4. Deploy & Run
```bash
# Copy WAR to Tomcat
copy target\gustocraft.war C:\tomcat\webapps\

# Start Tomcat
C:\tomcat\bin\startup.bat

# Open browser
http://localhost:8080/gustocraft/
```

### 5. Test Login
- **Username**: john_cook
- **Password**: Password123!

---

## 📂 Key Files Quick Reference

| File | Purpose | Edit For |
|------|---------|----------|
| `database/schema.sql` | Database tables | Database structure changes |
| `database/seed_data.sql` | Sample data | Adding test users/recipes |
| `pom.xml` | Maven dependencies | Adding libraries |
| `src/main/webapp/WEB-INF/web.xml` | Web config | Session timeout, error pages |
| `src/main/java/.../util/DatabaseUtil.java` | DB connection | Database credentials |
| `src/main/java/.../service/GeminiAIService.java` | AI config | Gemini API settings |

---

## 🎯 Core Functionality

### Recipe Search by Ingredients
```
Flow: User selects ingredients → SearchServlet → RecipeRecommendationService 
      → Scoring algorithm (40% match, 30% popularity, 20% rating, 10% views)
      → Results displayed sorted by score
```

**Endpoint**: `/search/byIngredients?ingredients=1,2,3`

**Algorithm Formula**:
```
Score = (Match% × 0.4) + (Popularity × 0.3) + (Rating × 0.2) + (Views × 0.1)
```

### AI Chatbot Integration
```
Flow: User message → ChatbotServlet → GeminiAIService → Gemini API
      → Response parsed → Returned as JSON → Displayed in chat
```

**Endpoints**:
- `/chatbot/chat` - General chat
- `/chatbot/suggest` - Recipe suggestions
- `/chatbot/guidance` - Cooking help
- `/chatbot/substitute` - Ingredient alternatives

**Response Format**:
```json
{
  "success": true,
  "message": "Here are 3 recipes...",
  "timestamp": 1234567890
}
```

### Recommendation Scoring Example

**User has**: tomato (1), garlic (3), pasta (5)
**Recipe**: Spaghetti Carbonara
- Needs: pasta (5), egg (7), bacon (8), garlic (3), cream (9)
- User has: 3/5 ingredients = 60% match
- Popularity: 3200 views / 10000 = 0.32 → 32%
- Rating: 4.5/5 = 90%
- View Score: min(3200/500, 100) = 100%

**Final Score** = (0.60 × 0.4) + (0.32 × 0.3) + (0.90 × 0.2) + (1.0 × 0.1)
               = 0.24 + 0.096 + 0.18 + 0.1
               = **0.616 = 61.6/100**

---

## 🔑 Important Credentials

### Test Users (Pre-seeded)

**Admin User**
```
Username: admin_chef
Password: Password123!
Role: ADMIN
```

**Regular User**
```
Username: john_cook
Password: Password123!
Role: USER
```

### Database
```
Host: localhost
Port: 3306
Database: gustocraft_db
Username: root
Password: [your MySQL password]
```

---

## 🛠️ Common Development Tasks

### Add a New Recipe (SQL)
```sql
INSERT INTO recipes (title, slug, description, instructions, category_id, 
                     author_id, prep_time, cook_time, difficulty)
VALUES ('My Recipe', 'my-recipe', 'Description...', 'Steps...', 1, 1, 15, 30, 'Easy');
```

### Add Recipe Ingredients (SQL)
```sql
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit, is_optional)
VALUES (1, 5, 2, 'cups', FALSE);
```

### Create New User (SQL)
```sql
INSERT INTO users (username, email, password_hash, first_name, last_name, role)
VALUES ('newuser', 'new@email.com', '$2a$10$...', 'First', 'Last', 'USER');
```

### Query Popular Recipes (SQL)
```sql
SELECT * FROM recipes 
ORDER BY view_count DESC, avg_rating DESC 
LIMIT 10;
```

### View All Reviews for Recipe (SQL)
```sql
SELECT r.*, u.username, u.profile_image
FROM reviews r
JOIN users u ON r.user_id = u.user_id
WHERE r.recipe_id = 1
ORDER BY r.created_at DESC;
```

---

## 🐛 Quick Troubleshooting

### Problem: Database Connection Failed
```
❌ Error: "No database connection"
✅ Solution:
1. Start MySQL: net start MySQL80 (Windows)
2. Check DatabaseUtil.java credentials
3. Verify: mysql -u root -p -e "SHOW DATABASES;"
```

### Problem: Tomcat Port in Use
```
❌ Error: "Address already in use: bind"
✅ Solution:
1. Windows: netstat -ano | findstr :8080
2. Kill process: taskkill /PID [PID] /F
3. Or change port in C:\tomcat\conf\server.xml
```

### Problem: Maven Build Fails
```
❌ Error: "COMPILATION ERROR"
✅ Solution:
1. Check Java: java -version (11+)
2. Clean: mvn clean
3. Rebuild: mvn clean package -X
```

### Problem: API Not Working
```
❌ Error: "AI assistant unavailable"
✅ Solution:
1. Check API key: echo %GEMINI_API_KEY%
2. Verify at https://ai.google.dev/
3. Test internet connection
4. Check logs: type C:\tomcat\logs\catalina.out
```

---

## 🔐 Security Checklist

- ✅ Use PreparedStatements (prevents SQL injection)
- ✅ Sanitize user input (prevents XSS)
- ✅ Hash passwords with BCrypt (minimum 10 salt rounds)
- ✅ Enable HTTPS for production
- ✅ Use environment variables for secrets (API keys, passwords)
- ✅ Set session timeout appropriately (30 minutes default)
- ✅ Configure http-only cookies
- ✅ Validate all inputs server-side

---

## 📊 Performance Tips

1. **Database**: Use indexes on frequently queried columns
2. **Queries**: Use EXPLAIN to analyze slow queries
3. **Caching**: Cache popular recipes and ingredient lists
4. **Connection Pool**: Consider HikariCP for production
5. **Logging**: Use SLF4J, don't log sensitive data

---

## 🧪 Quick Tests

### Test User Registration
```
1. Go to: http://localhost:8080/gustocraft/auth/register
2. Fill form with:
   - Username: testuser123
   - Email: test@example.com
   - Password: TestPass123!
   - Confirm: TestPass123!
3. Click Register
4. Expected: Redirected to login
```

### Test Recipe Search
```
1. Login with john_cook / Password123!
2. Click "Search by Ingredients"
3. Select: tomato, garlic, pasta
4. Click Search
5. Expected: Results in < 2 seconds with match %
```

### Test AI Chatbot
```
1. Click "Chatbot" in navigation
2. Type: "I have tomato and garlic"
3. Expected: AI suggests recipes within 5 seconds
```

---

## 📈 Monitoring URLs

| Purpose | URL |
|---------|-----|
| Homepage | http://localhost:8080/gustocraft/ |
| Login | http://localhost:8080/gustocraft/auth/login |
| Search | http://localhost:8080/gustocraft/search/byIngredients |
| Chatbot | http://localhost:8080/gustocraft/views/chatbot.jsp |
| Tomcat Manager | http://localhost:8080/manager/html |

---

## 📋 Database Backup

```bash
# Backup database
mysqldump -u root -p gustocraft_db > gustocraft_backup.sql

# Restore database
mysql -u root -p gustocraft_db < gustocraft_backup.sql
```

---

## 🚢 Production Deployment Checklist

- [ ] All unit tests pass: `mvn test`
- [ ] Build successful: `mvn clean package`
- [ ] Database backed up
- [ ] Gemini API key configured
- [ ] MySQL running and accessible
- [ ] Tomcat configured and started
- [ ] WAR file deployed to webapps/
- [ ] Browser can access http://localhost:8080/gustocraft/
- [ ] Can login with test user
- [ ] Recipes display correctly
- [ ] Search works
- [ ] Chatbot responds
- [ ] Reviews can be added
- [ ] Favorites can be toggled

---

## 📞 Support Resources

| Resource | Location |
|----------|----------|
| Architecture | `docs/ARCHITECTURE.md` |
| Deployment | `docs/DEPLOYMENT.md` |
| Testing | `docs/TESTING.md` |
| Code Comments | All `.java` files |
| Database Schema | `database/schema.sql` |
| Test Data | `database/seed_data.sql` |

---

## 🎓 API Endpoints Summary

### Authentication
- `POST /auth/login` - Login with credentials
- `POST /auth/register` - Register new user
- `GET /auth/logout` - Logout (invalidate session)

### Recipes
- `GET /recipe/view?slug=recipe-name` - View recipe details
- `POST /recipe/addReview` - Add review and rating
- `POST /recipe/toggleFavorite` - Add/remove favorite
- `GET /recipe/isFavorite?recipeId=1` - Check favorite status

### Search
- `GET /search/byIngredients?ingredients=1,2,3` - Search by ingredients
- `GET /search/byText?query=pasta` - Full-text search
- `GET /search/suggest?q=tom` - Ingredient autocomplete

### Chatbot
- `POST /chatbot/chat` - General chat message
- `POST /chatbot/suggest` - Get recipe suggestions
- `POST /chatbot/guidance` - Get cooking guidance
- `POST /chatbot/substitute` - Get ingredient substitutes

---

## 🎯 Key Metrics to Track

| Metric | Target | How to Measure |
|--------|--------|----------------|
| User Satisfaction | ≥ 4.2/5 | Post-session survey |
| Recipe Match Accuracy | ≥ 75% | % recipes >50% match |
| Search Response Time | < 2s | Performance testing |
| AI Response Time | < 5s | Performance testing |
| Database Query Time | < 100ms | Query logging |
| User Retention | ≥ 60% | 7-day return rate |

---

## 🔄 Development Workflow

```
1. Clone/Extract Project
   └─> cd gustocraft

2. Setup Database
   └─> mysql < database/schema.sql
   └─> mysql gustocraft_db < database/seed_data.sql

3. Configure Credentials
   └─> Edit DatabaseUtil.java
   └─> Set GEMINI_API_KEY environment variable

4. Build Project
   └─> mvn clean package

5. Deploy to Tomcat
   └─> Copy target/gustocraft.war to C:\tomcat\webapps\

6. Start Application
   └─> C:\tomcat\bin\startup.bat

7. Test Application
   └─> http://localhost:8080/gustocraft/
   └─> Login with john_cook / Password123!

8. Run Tests
   └─> mvn test

9. Monitor Logs
   └─> tail -f C:\tomcat\logs\catalina.out
```

---

## Version Info

- **Gustocraft**: v1.0.0
- **Java**: 11+ required
- **MySQL**: 8.0+ required
- **Tomcat**: 10+ required
- **Maven**: 3.6+ required

---

**Last Updated**: January 2026
**Status**: Production Ready ✅

