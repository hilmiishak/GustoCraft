# Changelog

All notable changes to GustoCraft will be documented in this file.

## [v1.0.0] - December 2024

### ✨ Added
- **Favorite Toggle System** ❤️
  - One-click heart button on all recipe cards
  - Smooth animation on toggle (filled/unfilled heart)
  - AJAX-based instant save without page refresh
  - Backend API: `POST /recipe/toggleFavorite`
  - Heart button positioned on top-right of recipe images

- **Database Population**
  - Added 50 common ingredients (vegetables, proteins, grains, spices, etc.)
  - Added 16 diverse recipes covering 8 cuisines
  - Complete recipe-ingredient relationships with quantities
  - SQL scripts: `add_ingredients.sql` and `quick_recipes.sql`

- **Hybrid Recommendation System** 🎯
  - Multi-factor scoring algorithm (Match 60% + Rating 30% + Views 10%)
  - Match percentage badges showing ingredient coverage
  - Smart ranking considers user ratings and recipe popularity
  - Visual indicators: "75% Match (3/4 ingredients)"

- **AI Enhancements** 🤖
  - "Why This?" button for AI explanations of recommendations
  - Custom recipe generation when no matches found
  - Gemini 2.0 Flash integration
  - Context-aware prompts for better responses

- **UI Improvements**
  - Responsive favorite button with hover effects
  - Professional CSS animations
  - Recipe card hover effects (lift animation)
  - Mobile-responsive design with hamburger menu

### 🔧 Fixed
- Fixed RecipeDAO to match actual database schema (removed category_id and status fields)
- Fixed search.jsp property names (avgRating, totalTimeMinutes)
- Fixed recipe view to accept both ID and slug parameters
- Updated all SQL queries to remove references to non-existent tables

### 🎨 Changed
- Recipe cards now show favorite button overlay
- Search results include match percentage badges
- Navigation bar aligned across all pages
- Improved mobile responsiveness

### 📊 Data
- **Recipes**: 16 recipes
  - Italian: Spaghetti Carbonara, Margherita Pizza, Mushroom Risotto, Caprese Salad
  - Asian: Pad Thai, Chicken Fried Rice, Vegetable Stir Fry
  - Indian: Chicken Tikka Masala
  - Mexican: Beef Tacos
  - Greek: Greek Salad
  - Mediterranean: Grilled Salmon
  - American: Caesar Salad, Chocolate Chip Cookies
  - French: French Onion Soup
  - Russian: Beef Stroganoff

- **Ingredients**: 50 ingredients
  - Vegetables (20): Tomato, Onion, Garlic, Bell Pepper, Broccoli, Carrots, Cucumber, etc.
  - Proteins (10): Chicken Breast, Beef, Salmon, Shrimp, Eggs, Ground Beef, etc.
  - Dairy (8): Cheese, Milk, Cream, Butter, Yogurt, Parmesan Cheese
  - Grains (5): Rice, Pasta, Spaghetti, Flour
  - Others (7): Olive Oil, Lemon, Honey, Soy Sauce, plus herbs and spices

### 🧪 Testing
- Tested ingredient search with multiple queries
- Verified favorite toggle functionality
- Confirmed AI explanation generation
- Tested recipe generation fallback
- Validated mobile responsive layout

### 📝 Documentation
- Added FEATURES_COMPLETED.md - Complete feature documentation
- Added DEMO_GUIDE.md - Step-by-step demo instructions
- Updated README.md with new capabilities
- Added inline code comments

### 🔒 Security
- Session validation for favorite operations
- AJAX CSRF protection
- SQL injection prevention via prepared statements

### ⚡ Performance
- Optimized favorite toggle with AJAX (no page reload)
- Cached ingredient list for faster search
- Database indexes on foreign keys

---

## [Previous Versions]

### [v0.9.0] - November 2024
- Initial hybrid recommendation system
- Jakarta EE to Java EE migration (Tomcat 9 compatibility)
- Basic search functionality
- User authentication
- Recipe database schema

### [v0.8.0] - October 2024
- Project initialization
- Database design
- Basic servlet architecture
- UI mockups

---

## 🔮 Upcoming Features

### [v1.1.0] - Planned
- User recipe submissions
- Recipe reviews and comments
- Nutritional information display
- Meal planning calendar
- Grocery list generation

### [v1.2.0] - Planned
- Social features (share recipes, follow users)
- Recipe collections/cookbooks
- Advanced dietary filters (keto, paleo, etc.)
- Multi-language support
- Recipe print mode

### [v2.0.0] - Future
- Mobile app (Android/iOS)
- Voice-activated search
- AR cooking assistance
- Smart kitchen appliance integration
- Video recipe tutorials

---

## 📌 Version Scheme

We follow [Semantic Versioning](https://semver.org/):
- **MAJOR** version for incompatible API changes
- **MINOR** version for backward-compatible functionality
- **PATCH** version for backward-compatible bug fixes

---

## 🐛 Known Issues

None currently. Report bugs at: [GitHub Issues](https://github.com/yourusername/gustocraft/issues)

---

## 📝 Notes

- All features tested on Java 17, MySQL 8.0, Tomcat 9.0.96
- Compatible with modern browsers (Chrome 90+, Firefox 88+, Safari 14+, Edge 90+)
- Minimum screen resolution: 320px (mobile) to 1920px (desktop)

---

**Last Updated**: December 2024
