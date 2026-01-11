package com.gustocraft.dao;

import com.gustocraft.model.Favorite;
import com.gustocraft.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Favorite Data Access Object (DAO)
 * Handles all database operations for Favorite entity
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class FavoriteDAO {

    /**
     * Add recipe to favorites
     * 
     * @param userId User ID
     * @param recipeId Recipe ID
     * @return true if successful
     */
    public boolean addFavorite(int userId, int recipeId) {
        String sql = "INSERT INTO favorites (user_id, recipe_id) VALUES (?, ?)";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, recipeId);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            if (e.getMessage().contains("Duplicate entry")) {
                System.out.println("Recipe already in favorites");
            } else {
                System.err.println("Error adding favorite: " + e.getMessage());
            }
        }
        return false;
    }

    /**
     * Remove recipe from favorites
     * 
     * @param userId User ID
     * @param recipeId Recipe ID
     * @return true if successful
     */
    public boolean removeFavorite(int userId, int recipeId) {
        String sql = "DELETE FROM favorites WHERE user_id = ? AND recipe_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, recipeId);
            
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error removing favorite: " + e.getMessage());
        }
        return false;
    }

    /**
     * Check if recipe is in user's favorites
     * 
     * @param userId User ID
     * @param recipeId Recipe ID
     * @return true if in favorites
     */
    public boolean isFavorite(int userId, int recipeId) {
        String sql = "SELECT favorite_id FROM favorites WHERE user_id = ? AND recipe_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setInt(2, recipeId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            System.err.println("Error checking favorite: " + e.getMessage());
        }
        return false;
    }

    /**
     * Get user's favorite recipes
     * 
     * @param userId User ID
     * @return List of favorite recipes
     */
    public List<Favorite> getUserFavorites(int userId) {
        String sql = "SELECT f.*, r.title as recipe_name, r.image_url as recipe_image " +
                    "FROM favorites f " +
                    "JOIN recipes r ON f.recipe_id = r.recipe_id " +
                    "WHERE f.user_id = ? " +
                    "ORDER BY f.created_at DESC";
        
        List<Favorite> favorites = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    favorites.add(mapResultSetToFavorite(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving user favorites: " + e.getMessage());
        }
        return favorites;
    }

    /**
     * Get favorite count for a recipe
     * 
     * @param recipeId Recipe ID
     * @return Number of times recipe was favorited
     */
    public int getFavoriteCount(int recipeId) {
        String sql = "SELECT COUNT(*) as count FROM favorites WHERE recipe_id = ?";
        
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, recipeId);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt("count");
                }
            }
        } catch (SQLException e) {
            System.err.println("Error getting favorite count: " + e.getMessage());
        }
        return 0;
    }

    /**
     * Get most favorited recipes
     * 
     * @param limit Maximum number to return
     * @return List of most favorited recipes
     */
    public List<Favorite> getMostFavoritedRecipes(int limit) {
        String sql = "SELECT f.*, r.title as recipe_name, r.image_url as recipe_image " +
                    "FROM favorites f " +
                    "JOIN recipes r ON f.recipe_id = r.recipe_id " +
                    "GROUP BY f.recipe_id " +
                    "ORDER BY COUNT(*) DESC " +
                    "LIMIT ?";
        
        List<Favorite> favorites = new ArrayList<>();
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, limit);
            
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    favorites.add(mapResultSetToFavorite(rs));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error retrieving popular favorites: " + e.getMessage());
        }
        return favorites;
    }

    private Favorite mapResultSetToFavorite(ResultSet rs) throws SQLException {
        Favorite favorite = new Favorite();
        favorite.setFavoriteId(rs.getInt("favorite_id"));
        favorite.setUserId(rs.getInt("user_id"));
        favorite.setRecipeId(rs.getInt("recipe_id"));
        favorite.setCreatedAt(rs.getTimestamp("created_at"));
        favorite.setRecipeName(rs.getString("recipe_name"));
        favorite.setRecipeImage(rs.getString("recipe_image"));
        return favorite;
    }
}
