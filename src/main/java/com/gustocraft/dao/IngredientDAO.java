package com.gustocraft.dao;

import com.gustocraft.model.Ingredient;
import com.gustocraft.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Ingredient Data Access Object (DAO)
 * Handles all database operations for Ingredient entity
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class IngredientDAO {

    /**
     * Get ingredient by ID
     * 
     * @param ingredientId Ingredient ID
     * @return Ingredient object, or null if not found
     */
    public Ingredient getIngredientById(int ingredientId) {
        String sql = "SELECT * FROM ingredients WHERE ingredient_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, ingredientId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToIngredient(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving ingredient: " + e.getMessage());
        }
        return null;
    }

    /**
     * Get ingredient by name
     * 
     * @param name Ingredient name
     * @return Ingredient object, or null if not found
     */
    public Ingredient getIngredientByName(String name) {
        String sql = "SELECT * FROM ingredients WHERE name = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, name);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToIngredient(rs);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving ingredient by name: " + e.getMessage());
        }
        return null;
    }

    /**
     * Get all common ingredients
     * 
     * @return List of common ingredients
     */
    public List<Ingredient> getCommonIngredients() {
        String sql = "SELECT * FROM ingredients WHERE is_common = TRUE ORDER BY name";
        return executeQuery(sql);
    }

    /**
     * Get ingredients by category
     * 
     * @param category Ingredient category
     * @return List of ingredients in category
     */
    public List<Ingredient> getIngredientsByCategory(String category) {
        String sql = "SELECT * FROM ingredients WHERE category = ? ORDER BY name";
        List<Ingredient> ingredients = new ArrayList<>();
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, category);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    ingredients.add(mapResultSetToIngredient(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving ingredients by category: " + e.getMessage());
        }
        return ingredients;
    }

    /**
     * Search ingredients by name
     * 
     * @param searchQuery Search term
     * @return List of matching ingredients
     */
    public List<Ingredient> searchIngredients(String searchQuery) {
        String sql = "SELECT * FROM ingredients WHERE name LIKE ? ORDER BY is_common DESC, name";
        List<Ingredient> ingredients = new ArrayList<>();
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, "%" + searchQuery + "%");
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    ingredients.add(mapResultSetToIngredient(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error searching ingredients: " + e.getMessage());
        }
        return ingredients;
    }

    /**
     * Get all ingredients
     * 
     * @return List of all ingredients
     */
    public List<Ingredient> getAllIngredients() {
        String sql = "SELECT * FROM ingredients ORDER BY name";
        return executeQuery(sql);
    }

    /**
     * Get ingredients by IDs
     * 
     * @param ingredientIds List of ingredient IDs
     * @return List of ingredients
     */
    public List<Ingredient> getIngredientsByIds(List<Integer> ingredientIds) {
        if (ingredientIds == null || ingredientIds.isEmpty()) {
            return new ArrayList<>();
        }
        
        StringBuilder placeholders = new StringBuilder();
        for (int i = 0; i < ingredientIds.size(); i++) {
            if (i > 0) placeholders.append(",");
            placeholders.append("?");
        }
        
        String sql = "SELECT * FROM ingredients WHERE ingredient_id IN (" + placeholders + ") ORDER BY name";
        List<Ingredient> ingredients = new ArrayList<>();
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            for (int i = 0; i < ingredientIds.size(); i++) {
                pstmt.setInt(i + 1, ingredientIds.get(i));
            }
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    ingredients.add(mapResultSetToIngredient(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving ingredients by IDs: " + e.getMessage());
        }
        return ingredients;
    }

    /**
     * Get substitutes for an ingredient
     * 
     * @param ingredientId Original ingredient ID
     * @return List of substitute ingredients
     */
    public List<Ingredient> getIngredientSubstitutes(int ingredientId) {
        String sql = "SELECT ing.* FROM ingredients ing " +
                    "JOIN ingredient_substitutions subs ON ing.ingredient_id = subs.substitute_ingredient_id " +
                    "WHERE subs.original_ingredient_id = ? AND subs.is_verified = TRUE " +
                    "ORDER BY ing.name";
        
        List<Ingredient> substitutes = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, ingredientId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    substitutes.add(mapResultSetToIngredient(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving ingredient substitutes: " + e.getMessage());
        }
        return substitutes;
    }

    private List<Ingredient> executeQuery(String sql) {
        List<Ingredient> ingredients = new ArrayList<>();
        
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                ingredients.add(mapResultSetToIngredient(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error executing ingredient query: " + e.getMessage());
        }
        return ingredients;
    }

    private Ingredient mapResultSetToIngredient(ResultSet rs) throws SQLException {
        Ingredient ingredient = new Ingredient();
        ingredient.setIngredientId(rs.getInt("ingredient_id"));
        ingredient.setName(rs.getString("name"));
        // Note: These columns don't exist in current simplified schema:
        // category, unit, calories_per_100g, image_url, is_common
        return ingredient;
    }

    /**
     * Get ingredient IDs by names (for recommendation system)
     * Uses LIKE matching to find ingredients containing the search terms
     * 
     * @param ingredientNames List of ingredient names
     * @return List of ingredient IDs (distinct)
     */
    public List<Integer> getIngredientIdsByNames(List<String> ingredientNames) {
        if (ingredientNames == null || ingredientNames.isEmpty()) {
            System.out.println("[DEBUG] getIngredientIdsByNames called with empty/null list");
            return new ArrayList<>();
        }

        System.out.println("[DEBUG] getIngredientIdsByNames input: " + ingredientNames);
        List<Integer> ingredientIds = new ArrayList<>();

        // Build OR clauses with LIKE for partial matching
        StringBuilder whereClause = new StringBuilder();
        for (int i = 0; i < ingredientNames.size(); i++) {
            if (i > 0) whereClause.append(" OR ");
            whereClause.append("LOWER(name) LIKE ?");
        }

        String sql = "SELECT DISTINCT ingredient_id, name FROM ingredients WHERE " + whereClause.toString();

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // Set ingredient names with wildcards for LIKE matching
            for (int i = 0; i < ingredientNames.size(); i++) {
                pstmt.setString(i + 1, "%" + ingredientNames.get(i).toLowerCase() + "%");
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("ingredient_id");
                    String name = rs.getString("name");
                    ingredientIds.add(id);
                    System.out.println("[DEBUG] Matched ingredient: " + name + " (ID: " + id + ")");
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting ingredient IDs by names: " + e.getMessage());
        }

        System.out.println("[DEBUG] getIngredientIdsByNames found IDs: " + ingredientIds);
        return ingredientIds;
    }
}
