# 🧪 GustoCraft Demo Test Guide

## Quick Start (15 seconds)

1. **Open browser**: http://localhost/gustocraft
2. **Login**: 
   - Username: `john_cook`
   - Password: `test123`
3. **You're in!** Welcome to the dashboard

---

## 🎯 Demo Flow (5 minutes)

### Part 1: Show Hybrid Recommendations (2 min)

**Steps**:
1. Click "Search" in navbar
2. Click "By Ingredients" tab (should be active by default)
3. Enter: **chicken, tomato, garlic**
4. Press Search

**What to Show**:
- ✅ Recipe cards appear
- ✅ **Match badges**: "75% Match (3/4)" or similar
- ✅ Recipes ranked by hybrid score (match % + rating + views)
- ✅ Each card shows: rating, difficulty, time, image

**Say This**:
> "The system uses a hybrid algorithm that combines ingredient matching (60%), user ratings (30%), and popularity (10%) to rank recipes. You can see the match percentage showing how many ingredients you have."

---

### Part 2: AI Explanation (1 min)

**Steps**:
1. On any recipe card, click **"Why this?"** button
2. Wait 2 seconds for AI response

**What to Show**:
- ✅ AI explanation appears below button
- ✅ Mentions ingredient matches
- ✅ Explains why it's a good fit
- ✅ May suggest substitutions

**Say This**:
> "The 'Why this?' feature uses Gemini AI to explain the recommendation logic, considering your ingredients and the recipe's characteristics. This adds transparency to the recommendation system."

---

### Part 3: Favorite Functionality (1 min)

**Steps**:
1. On any recipe card, look at **top-right corner**
2. See the **heart button** ❤️
3. **Click it** - heart fills with red
4. **Click again** - heart empties
5. No page refresh needed!

**What to Show**:
- ✅ Smooth animation
- ✅ Instant toggle (no page reload)
- ✅ Red filled heart = favorited
- ✅ Outline heart = not favorited

**Say This**:
> "Users can instantly favorite recipes with one click. The heart animates smoothly and the state is saved to the database immediately via AJAX. You can then access all your favorites from the Favorites page."

---

### Part 4: AI Recipe Generation (1 min)

**Steps**:
1. Search for: **dragon fruit, quinoa, truffle**
2. No recipes found (expected!)
3. Click **"Generate with AI"** button
4. Wait 5-10 seconds

**What to Show**:
- ✅ Loading spinner
- ✅ AI generates custom recipe
- ✅ Shows: title, ingredients, instructions
- ✅ Tailored to your exact ingredients

**Say This**:
> "When no recipes match, instead of showing empty results, the system offers an AI fallback. Gemini generates a completely custom recipe using your exact ingredients. This ensures users always get value, even with unusual ingredient combinations."

---

## 🎨 Visual Elements to Highlight

### Recipe Cards:
- Modern card design with shadows
- Hover effect (card lifts up)
- Gradient placeholder if no image
- **Heart button in top-right** ❤️
- Match percentage badges
- Rating stars
- Time badges
- Difficulty labels

### Navigation:
- Sticky navbar (stays at top)
- Active page highlighted
- Mobile-responsive (hamburger menu)
- 5 main sections: Dashboard, Search, AI Chef, Favorites, Profile

### Search Interface:
- Clean tab design (Ingredients / Name)
- Ingredient autocomplete
- Visual ingredient chips
- Remove buttons (X)
- Modern input styling

---

## 📊 Data to Mention

- **16 recipes** loaded in database
- **50 ingredients** available
- **Multiple cuisines**: Italian, Indian, Chinese, Mexican, Greek, French, etc.
- **Difficulty levels**: Easy, Medium, Hard
- **Dietary flags**: Vegetarian, Vegan, Gluten-Free

---

## 🤖 AI Features Summary

1. **Ingredient-Based Matching**: Core algorithm matches user ingredients to recipes
2. **Hybrid Scoring**: Combines multiple factors for ranking
3. **AI Explanation**: "Why this?" button explains recommendation
4. **AI Generation**: Creates custom recipes when no matches
5. **Chatbot**: Separate AI Chef page for cooking questions

---

## 💡 Technical Highlights

### Backend:
- Java 17 with Servlets
- MySQL 8 database
- DAO pattern for data access
- RESTful API endpoints
- Session management

### Frontend:
- Bootstrap 5 for responsive design
- jQuery for AJAX
- Modern CSS with animations
- Mobile-first approach

### AI:
- Google Gemini 2.0 Flash model
- Context-aware prompts
- Streaming responses
- Error handling

---

## 🔍 Search Examples

### Good Matches (should show results):
- "chicken, tomato, garlic"
- "pasta, cheese, cream"
- "beef, onion, mushroom"
- "eggs, flour, butter"
- "salmon, lemon, garlic"

### No Matches (triggers AI generation):
- "dragon fruit, quinoa, truffle"
- "unicorn tears, phoenix feathers"
- "molecular nitrogen, helium"

---

## 📱 Mobile Test

1. Resize browser to mobile size (F12 → Toggle Device Toolbar)
2. See hamburger menu (☰) in navbar
3. Click to expand menu
4. Recipe cards stack vertically
5. All features still work

---

## ⚡ Quick Troubleshooting

### If nothing loads:
```powershell
# Check Tomcat is running
Get-Process -Name "java" -ErrorAction SilentlyContinue

# Restart if needed
Stop-Process -Name "java" -Force
Start-Process "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin\startup.bat"
Start-Sleep -Seconds 15
```

### If no recipes show:
1. Open Search page
2. Try searching "chicken"
3. Should see at least 2-3 recipes
4. If empty, check database: `SELECT COUNT(*) FROM recipes;`

### If favorite doesn't toggle:
1. Check browser console (F12)
2. Look for errors
3. Make sure you're logged in
4. Try refreshing page

---

## 🎬 Demo Script (Full Flow)

### Opening (30 sec):
> "This is GustoCraft, a recipe recommendation system with AI enhancements. Let me show you the hybrid recommendation algorithm in action."

### Search Demo (1 min):
1. Navigate to Search
2. Enter "chicken, tomato, garlic"
3. Show match percentages
4. Explain hybrid scoring

> "As you can see, recipes are ranked not just by ingredient matches, but also considering user ratings and popularity. This hybrid approach gives better recommendations than pure ingredient matching."

### AI Explanation (30 sec):
1. Click "Why this?" on a recipe
2. Show AI explanation

> "The system adds transparency by explaining why each recipe was recommended. This uses Gemini AI to analyze the match and provide context."

### Favorite System (30 sec):
1. Click heart button
2. Show toggle effect

> "Users can favorite recipes with one click. The state is saved immediately and accessible from their Favorites page."

### AI Fallback (1 min):
1. Search unusual ingredients
2. Show AI generation

> "When no recipes match, instead of showing empty results, the system offers to generate a custom recipe. This ensures users always get value."

### Closing (30 sec):
> "The system successfully combines traditional ingredient-based matching with modern AI capabilities, creating a more intelligent and user-friendly recipe recommendation experience."

---

## ✅ Checklist Before Demo

- [ ] Tomcat running (check process)
- [ ] Browser open to http://localhost/gustocraft
- [ ] Logged in as john_cook
- [ ] Search page loaded
- [ ] Test search works (try "chicken")
- [ ] Heart button visible on cards
- [ ] AI explanation works
- [ ] Mobile view tested
- [ ] Presentation ready
- [ ] Confident with flow

---

## 🎓 Key Points to Emphasize

1. **Hybrid Algorithm**: Not just simple matching - considers multiple factors
2. **AI Transparency**: "Why this?" adds explainability
3. **User Engagement**: Favorite system for personalization
4. **Graceful Fallback**: AI generation when no matches
5. **Modern UX**: Responsive design, smooth animations
6. **Technical Excellence**: Clean code, proper architecture

---

**Good luck with your demo! 🚀**

*Remember: Speak clearly, highlight the AI features, and show the favorite toggle - these are your unique selling points!*
