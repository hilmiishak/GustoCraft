package com.gustocraft.model;

import java.io.Serializable;

/**
 * RecipeMatch Model
 * Represents a recipe with its matching score and metadata
 * Used for recommendation system
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class RecipeMatch implements Serializable {
    private static final long serialVersionUID = 1L;

    private Recipe recipe;
    private int matchedIngredients;
    private int totalIngredients;
    private double matchPercentage;
    private double score;

    // Constructors
    public RecipeMatch() {
    }

    public RecipeMatch(Recipe recipe, int matchedIngredients, int totalIngredients) {
        this.recipe = recipe;
        this.matchedIngredients = matchedIngredients;
        this.totalIngredients = totalIngredients;
        calculateMatchPercentage();
    }

    /**
     * Calculate match percentage based on ingredient overlap
     */
    public void calculateMatchPercentage() {
        if (totalIngredients > 0) {
            this.matchPercentage = ((double) matchedIngredients / totalIngredients) * 100.0;
        } else {
            this.matchPercentage = 0.0;
        }
    }

    // Getters and Setters
    public Recipe getRecipe() {
        return recipe;
    }

    public void setRecipe(Recipe recipe) {
        this.recipe = recipe;
    }

    public int getMatchedIngredients() {
        return matchedIngredients;
    }

    public void setMatchedIngredients(int matchedIngredients) {
        this.matchedIngredients = matchedIngredients;
        calculateMatchPercentage();
    }

    public int getTotalIngredients() {
        return totalIngredients;
    }

    public void setTotalIngredients(int totalIngredients) {
        this.totalIngredients = totalIngredients;
        calculateMatchPercentage();
    }

    public double getMatchPercentage() {
        return matchPercentage;
    }

    public void setMatchPercentage(double matchPercentage) {
        this.matchPercentage = matchPercentage;
    }

    public double getScore() {
        return score;
    }

    public void setScore(double score) {
        this.score = score;
    }

    @Override
    public String toString() {
        return "RecipeMatch{" +
                "recipe=" + (recipe != null ? recipe.getTitle() : "null") +
                ", matchedIngredients=" + matchedIngredients +
                ", totalIngredients=" + totalIngredients +
                ", matchPercentage=" + String.format("%.1f", matchPercentage) + "%" +
                ", score=" + String.format("%.2f", score) +
                '}';
    }
}
