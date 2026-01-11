package com.gustocraft.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Recipe Entity Model
 * Represents a recipe in the Gustocraft system
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class Recipe implements Serializable {
    private static final long serialVersionUID = 1L;

    private int recipeId;
    private String title;
    private String slug;
    private String description;
    private String instructions;
    private int categoryId;
    private String categoryName; // For display
    private int authorId;
    private String authorName; // For display
    private int prepTimeMinutes;
    private int cookTimeMinutes;
    private int servings;
    private String difficulty;
    private String cuisine;
    private String imageUrl;
    private String videoUrl;
    private int caloriesPerServing;
    private boolean isVegetarian;
    private boolean isVegan;
    private boolean isGlutenFree;
    private boolean isFeatured;
    private int viewCount;
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private double avgRating;
    private int reviewCount;
    private int favoriteCount;

    // Constructors
    public Recipe() {
    }

    public Recipe(int recipeId, String title, String description, String instructions,
                  int categoryId, int prepTimeMinutes, int cookTimeMinutes, int servings,
                  String difficulty, String cuisine, String imageUrl) {
        this.recipeId = recipeId;
        this.title = title;
        this.description = description;
        this.instructions = instructions;
        this.categoryId = categoryId;
        this.prepTimeMinutes = prepTimeMinutes;
        this.cookTimeMinutes = cookTimeMinutes;
        this.servings = servings;
        this.difficulty = difficulty;
        this.cuisine = cuisine;
        this.imageUrl = imageUrl;
    }

    public Recipe(String title, String slug, String description, String instructions,
                  int categoryId, int authorId, int prepTimeMinutes, int cookTimeMinutes,
                  int servings, String difficulty, String cuisine, String imageUrl,
                  int caloriesPerServing, boolean isVegetarian, boolean isVegan,
                  boolean isGlutenFree) {
        this.title = title;
        this.slug = slug;
        this.description = description;
        this.instructions = instructions;
        this.categoryId = categoryId;
        this.authorId = authorId;
        this.prepTimeMinutes = prepTimeMinutes;
        this.cookTimeMinutes = cookTimeMinutes;
        this.servings = servings;
        this.difficulty = difficulty;
        this.cuisine = cuisine;
        this.imageUrl = imageUrl;
        this.caloriesPerServing = caloriesPerServing;
        this.isVegetarian = isVegetarian;
        this.isVegan = isVegan;
        this.isGlutenFree = isGlutenFree;
        this.status = "PUBLISHED";
        this.viewCount = 0;
    }

    // Getters and Setters
    public int getRecipeId() { return recipeId; }
    public void setRecipeId(int recipeId) { this.recipeId = recipeId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getSlug() { return slug; }
    public void setSlug(String slug) { this.slug = slug; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getInstructions() { return instructions; }
    public void setInstructions(String instructions) { this.instructions = instructions; }

    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public int getAuthorId() { return authorId; }
    public void setAuthorId(int authorId) { this.authorId = authorId; }

    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public int getPrepTimeMinutes() { return prepTimeMinutes; }
    public void setPrepTimeMinutes(int prepTimeMinutes) { this.prepTimeMinutes = prepTimeMinutes; }

    public int getCookTimeMinutes() { return cookTimeMinutes; }
    public void setCookTimeMinutes(int cookTimeMinutes) { this.cookTimeMinutes = cookTimeMinutes; }

    public int getTotalTimeMinutes() {
        return prepTimeMinutes + cookTimeMinutes;
    }

    public int getServings() { return servings; }
    public void setServings(int servings) { this.servings = servings; }

    public String getDifficulty() { return difficulty; }
    public void setDifficulty(String difficulty) { this.difficulty = difficulty; }

    public String getCuisine() { return cuisine; }
    public void setCuisine(String cuisine) { this.cuisine = cuisine; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getVideoUrl() { return videoUrl; }
    public void setVideoUrl(String videoUrl) { this.videoUrl = videoUrl; }

    public int getCaloriesPerServing() { return caloriesPerServing; }
    public void setCaloriesPerServing(int caloriesPerServing) { this.caloriesPerServing = caloriesPerServing; }

    public boolean isVegetarian() { return isVegetarian; }
    public void setVegetarian(boolean vegetarian) { isVegetarian = vegetarian; }

    public boolean isVegan() { return isVegan; }
    public void setVegan(boolean vegan) { isVegan = vegan; }

    public boolean isGlutenFree() { return isGlutenFree; }
    public void setGlutenFree(boolean glutenFree) { isGlutenFree = glutenFree; }

    public boolean isFeatured() { return isFeatured; }
    public void setFeatured(boolean featured) { isFeatured = featured; }

    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    public double getAvgRating() { return avgRating; }
    public void setAvgRating(double avgRating) { this.avgRating = avgRating; }

    public int getReviewCount() { return reviewCount; }
    public void setReviewCount(int reviewCount) { this.reviewCount = reviewCount; }

    public int getFavoriteCount() { return favoriteCount; }
    public void setFavoriteCount(int favoriteCount) { this.favoriteCount = favoriteCount; }

    @Override
    public String toString() {
        return "Recipe{" +
                "recipeId=" + recipeId +
                ", title='" + title + '\'' +
                ", difficulty='" + difficulty + '\'' +
                ", cuisine='" + cuisine + '\'' +
                ", avgRating=" + avgRating +
                '}';
    }
}
