package com.gustocraft.dao;

import com.gustocraft.model.Recipe;
import com.gustocraft.model.RecipeIngredient;
import com.gustocraft.model.RecipeMatch;
import com.gustocraft.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

public class RecipeDAO {

    // 1. Create Recipe
    public int createRecipe(Recipe recipe) {
        String sql = "INSERT INTO recipes (title, slug, description, instructions, " +
                     "prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, " +
                     "calories_per_serving, is_vegetarian, is_vegan, is_gluten_free, author_id, status) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PUBLISHED')";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, recipe.getTitle());
            pstmt.setString(2, recipe.getSlug());
            pstmt.setString(3, recipe.getDescription());
            pstmt.setString(4, recipe.getInstructions());
            pstmt.setInt(5, recipe.getPrepTimeMinutes());
            pstmt.setInt(6, recipe.getCookTimeMinutes());
            pstmt.setInt(7, recipe.getServings());
            pstmt.setString(8, recipe.getDifficulty());
            pstmt.setString(9, recipe.getCuisine());
            pstmt.setString(10, recipe.getImageUrl());
            pstmt.setInt(11, recipe.getCaloriesPerServing());
            pstmt.setBoolean(12, recipe.isVegetarian());
            pstmt.setBoolean(13, recipe.isVegan());
            pstmt.setBoolean(14, recipe.isGlutenFree());
            
            if (recipe.getAuthorId() > 0) {
                pstmt.setInt(15, recipe.getAuthorId());
            } else {
                pstmt.setNull(15, java.sql.Types.INTEGER);
            }
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    // 2. Update Recipe (THE FIX IS HERE)
    public boolean updateRecipe(Recipe recipe) {
        String sql = "UPDATE recipes SET title=?, description=?, instructions=?, " +
                     "category_id=?, prep_time_minutes=?, cook_time_minutes=?, servings=?, " +
                     "difficulty=?, cuisine=?, image_url=?, calories_per_serving=?, " +
                     "is_vegetarian=?, is_vegan=?, is_gluten_free=?, is_featured=? " +
                     "WHERE recipe_id=?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, recipe.getTitle());
            pstmt.setString(2, recipe.getDescription());
            pstmt.setString(3, recipe.getInstructions());
            
            // --- CRITICAL FIX: Handle 0 vs NULL ---
            if (recipe.getCategoryId() > 0) {
                pstmt.setInt(4, recipe.getCategoryId());
            } else {
                // If ID is 0, set database value to NULL so constraints don't fail
                pstmt.setNull(4, java.sql.Types.INTEGER); 
            }
            // -------------------------------------

            pstmt.setInt(5, recipe.getPrepTimeMinutes());
            pstmt.setInt(6, recipe.getCookTimeMinutes());
            pstmt.setInt(7, recipe.getServings());
            pstmt.setString(8, recipe.getDifficulty());
            pstmt.setString(9, recipe.getCuisine());
            pstmt.setString(10, recipe.getImageUrl());
            pstmt.setInt(11, recipe.getCaloriesPerServing());
            pstmt.setBoolean(12, recipe.isVegetarian());
            pstmt.setBoolean(13, recipe.isVegan());
            pstmt.setBoolean(14, recipe.isGlutenFree());
            pstmt.setBoolean(15, recipe.isFeatured());
            pstmt.setInt(16, recipe.getRecipeId());
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // --- Other Methods (Standard) ---

    public Recipe getRecipeById(int recipeId) {
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE r.recipe_id = ? " +
                     "GROUP BY r.recipe_id";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, recipeId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return mapResultSetToRecipe(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<Recipe> getRecipesByAuthor(int userId) {
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE r.author_id = ? AND r.status != 'DELETED' " +
                     "GROUP BY r.recipe_id ORDER BY r.created_at DESC";
        return executeRecipeQuery(sql, ps -> ps.setInt(1, userId));
    }

    public boolean deleteRecipe(int recipeId, int authorId) {
        String sql = "UPDATE recipes SET status = 'DELETED' WHERE recipe_id = ? AND author_id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, recipeId);
            pstmt.setInt(2, authorId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Recipe> getPopularRecipes(int limit) {
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE r.status = 'PUBLISHED' " +
                     "GROUP BY r.recipe_id ORDER BY r.view_count DESC LIMIT ?";
        return executeRecipeQuery(sql, ps -> ps.setInt(1, limit));
    }

    public List<Recipe> searchRecipes(String searchQuery, int limit) {
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE (r.title LIKE ? OR r.description LIKE ? OR r.instructions LIKE ?) " +
                     "GROUP BY r.recipe_id ORDER BY r.recipe_id DESC LIMIT ?";
        String likePattern = "%" + searchQuery + "%";
        return executeRecipeQuery(sql, ps -> {
            ps.setString(1, likePattern);
            ps.setString(2, likePattern);
            ps.setString(3, likePattern);
            ps.setInt(4, limit);
        });
    }

    public List<Recipe> getRecipesByCategory(int categoryId, int limit) {
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE r.category_id = ? AND r.status = 'PUBLISHED' " +
                     "GROUP BY r.recipe_id ORDER BY r.view_count DESC LIMIT ?";
        return executeRecipeQuery(sql, ps -> {
            ps.setInt(1, categoryId);
            ps.setInt(2, limit);
        });
    }

    public boolean incrementViewCount(int recipeId) {
        String sql = "UPDATE recipes SET view_count = view_count + 1 WHERE recipe_id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, recipeId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<RecipeIngredient> getRecipeIngredients(int recipeId) {
        String sql = "SELECT ri.*, ing.name as ingredient_name, ing.category " +
                     "FROM recipe_ingredients ri " +
                     "JOIN ingredients ing ON ri.ingredient_id = ing.ingredient_id " +
                     "WHERE ri.recipe_id = ? ORDER BY ri.display_order";
        List<RecipeIngredient> ingredients = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, recipeId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) ingredients.add(mapResultSetToRecipeIngredient(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return ingredients;
    }

    public int getRecipeCount() {
        String sql = "SELECT COUNT(*) as count FROM recipes WHERE status = 'PUBLISHED'";
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt("count");
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public boolean isFavorited(int userId, int recipeId) {
        String sql = "SELECT COUNT(*) FROM favorites WHERE user_id = ? AND recipe_id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            pstmt.setInt(2, recipeId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return rs.getInt(1) > 0;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<RecipeMatch> findRecipesByIngredients(List<Integer> ingredientIds) {
        if (ingredientIds == null || ingredientIds.isEmpty()) return new ArrayList<>();
        String placeholders = String.join(",", Collections.nCopies(ingredientIds.size(), "?"));
        String sql = "SELECT r.*, c.name as category_name, " +
                     "COUNT(DISTINCT ri.ingredient_id) as matched_count, " +
                     "(SELECT COUNT(*) FROM recipe_ingredients WHERE recipe_id = r.recipe_id) as total_ingredients, " +
                     "COALESCE(AVG(rv.rating), 0) as avg_rating, " +
                     "COUNT(DISTINCT rv.review_id) as review_count " +
                     "FROM recipes r " +
                     "JOIN recipe_ingredients ri ON r.recipe_id = ri.recipe_id " +
                     "LEFT JOIN categories c ON r.category_id = c.category_id " +
                     "LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id " +
                     "WHERE ri.ingredient_id IN (" + placeholders + ") AND r.status = 'PUBLISHED' " +
                     "GROUP BY r.recipe_id HAVING matched_count > 0 " +
                     "ORDER BY matched_count DESC, avg_rating DESC LIMIT 50";
        List<RecipeMatch> matches = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            for (int i = 0; i < ingredientIds.size(); i++) pstmt.setInt(i + 1, ingredientIds.get(i));
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    matches.add(new RecipeMatch(mapResultSetToRecipe(rs), rs.getInt("matched_count"), rs.getInt("total_ingredients")));
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return matches;
    }

    public int getReviewCountByUser(int userId) {
        String sql = "SELECT COUNT(*) FROM reviews WHERE user_id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public int getTotalViewsForAuthor(int authorId) {
        String sql = "SELECT SUM(view_count) FROM recipes WHERE author_id = ? AND status = 'PUBLISHED'";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, authorId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public int getRecipeCountByAuthor(int authorId) {
        String sql = "SELECT COUNT(*) FROM recipes WHERE author_id = ? AND status != 'DELETED'";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, authorId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // --- Helpers ---
    @FunctionalInterface private interface PreparedStatementSetter { void set(PreparedStatement ps) throws SQLException; }

    private List<Recipe> executeRecipeQuery(String sql, PreparedStatementSetter setter) {
        List<Recipe> recipes = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            setter.set(pstmt);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) recipes.add(mapResultSetToRecipe(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return recipes;
    }

    private Recipe mapResultSetToRecipe(ResultSet rs) throws SQLException {
        Recipe recipe = new Recipe();
        recipe.setRecipeId(rs.getInt("recipe_id"));
        recipe.setTitle(rs.getString("title"));
        recipe.setSlug(rs.getString("slug"));
        recipe.setDescription(rs.getString("description"));
        recipe.setInstructions(rs.getString("instructions"));
        recipe.setCategoryId(rs.getInt("category_id"));
        try { recipe.setCategoryName(rs.getString("category_name")); } catch (SQLException e) { recipe.setCategoryName("Uncategorized"); }
        try { recipe.setAuthorId(rs.getInt("author_id")); } catch (SQLException e) { recipe.setAuthorId(0); }
        recipe.setPrepTimeMinutes(rs.getInt("prep_time_minutes"));
        recipe.setCookTimeMinutes(rs.getInt("cook_time_minutes"));
        recipe.setServings(rs.getInt("servings"));
        recipe.setDifficulty(rs.getString("difficulty"));
        recipe.setCuisine(rs.getString("cuisine"));
        recipe.setImageUrl(rs.getString("image_url"));
        recipe.setCaloriesPerServing(rs.getInt("calories_per_serving"));
        recipe.setVegetarian(rs.getBoolean("is_vegetarian"));
        recipe.setVegan(rs.getBoolean("is_vegan"));
        recipe.setGlutenFree(rs.getBoolean("is_gluten_free"));
        recipe.setFeatured(rs.getBoolean("is_featured"));
        recipe.setViewCount(rs.getInt("view_count"));
        recipe.setStatus(rs.getString("status"));
        recipe.setCreatedAt(rs.getTimestamp("created_at"));
        try { recipe.setAvgRating(rs.getDouble("avg_rating")); } catch (SQLException e) { recipe.setAvgRating(0.0); }
        try { recipe.setReviewCount(rs.getInt("review_count")); } catch (SQLException e) { recipe.setReviewCount(0); }
        return recipe;
    }

    private RecipeIngredient mapResultSetToRecipeIngredient(ResultSet rs) throws SQLException {
        RecipeIngredient ing = new RecipeIngredient();
        ing.setRecipeIngredientId(rs.getInt("recipe_ingredient_id"));
        ing.setRecipeId(rs.getInt("recipe_id"));
        ing.setIngredientId(rs.getInt("ingredient_id"));
        try { ing.setQuantity(rs.getDouble("quantity")); } catch (SQLException e) { ing.setQuantity(0); }
        try { ing.setUnit(rs.getString("unit")); } catch (SQLException e) { ing.setUnit(""); }
        try { ing.setNotes(rs.getString("notes")); } catch (SQLException e) { ing.setNotes(""); }
        try { ing.setOptional(rs.getBoolean("is_optional")); } catch (SQLException e) { ing.setOptional(false); }
        ing.setIngredientName(rs.getString("ingredient_name"));
        return ing;
    }
}