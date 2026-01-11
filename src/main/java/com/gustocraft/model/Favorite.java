package com.gustocraft.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Favorite Entity Model
 * Represents a user's favorite recipe
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class Favorite implements Serializable {
    private static final long serialVersionUID = 1L;

    private int favoriteId;
    private int userId;
    private int recipeId;
    private Timestamp createdAt;
    
    // Display info
    private String recipeName;
    private String recipeImage;

    // Constructors
    public Favorite() {
    }

    public Favorite(int userId, int recipeId) {
        this.userId = userId;
        this.recipeId = recipeId;
    }

    // Getters and Setters
    public int getFavoriteId() { return favoriteId; }
    public void setFavoriteId(int favoriteId) { this.favoriteId = favoriteId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public int getRecipeId() { return recipeId; }
    public void setRecipeId(int recipeId) { this.recipeId = recipeId; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getRecipeName() { return recipeName; }
    public void setRecipeName(String recipeName) { this.recipeName = recipeName; }

    public String getRecipeImage() { return recipeImage; }
    public void setRecipeImage(String recipeImage) { this.recipeImage = recipeImage; }

    @Override
    public String toString() {
        return "Favorite{" +
                "favoriteId=" + favoriteId +
                ", userId=" + userId +
                ", recipeId=" + recipeId +
                '}';
    }
}
