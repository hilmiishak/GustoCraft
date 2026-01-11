package com.gustocraft.model;

import java.io.Serializable;

/**
 * RecipeIngredient Entity Model
 * Represents the relationship between a recipe and its ingredients
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class RecipeIngredient implements Serializable {
    private static final long serialVersionUID = 1L;

    private int recipeIngredientId;
    private int recipeId;
    private int ingredientId;
    private double quantity;
    private String unit;
    private String notes;
    private boolean isOptional;
    private int displayOrder;
    
    // Display info
    private String ingredientName;
    private String category;

    // Constructors
    public RecipeIngredient() {
    }

    public RecipeIngredient(int recipeId, int ingredientId, double quantity, String unit) {
        this.recipeId = recipeId;
        this.ingredientId = ingredientId;
        this.quantity = quantity;
        this.unit = unit;
    }

    public RecipeIngredient(int recipeId, int ingredientId, double quantity, String unit,
                            String notes, boolean isOptional, int displayOrder) {
        this.recipeId = recipeId;
        this.ingredientId = ingredientId;
        this.quantity = quantity;
        this.unit = unit;
        this.notes = notes;
        this.isOptional = isOptional;
        this.displayOrder = displayOrder;
    }

    // Getters and Setters
    public int getRecipeIngredientId() { return recipeIngredientId; }
    public void setRecipeIngredientId(int recipeIngredientId) { this.recipeIngredientId = recipeIngredientId; }

    public int getRecipeId() { return recipeId; }
    public void setRecipeId(int recipeId) { this.recipeId = recipeId; }

    public int getIngredientId() { return ingredientId; }
    public void setIngredientId(int ingredientId) { this.ingredientId = ingredientId; }

    public double getQuantity() { return quantity; }
    public void setQuantity(double quantity) { this.quantity = quantity; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public boolean isOptional() { return isOptional; }
    public void setOptional(boolean optional) { isOptional = optional; }

    public int getDisplayOrder() { return displayOrder; }
    public void setDisplayOrder(int displayOrder) { this.displayOrder = displayOrder; }

    public String getIngredientName() { return ingredientName; }
    public void setIngredientName(String ingredientName) { this.ingredientName = ingredientName; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getDisplayString() {
        return quantity + " " + unit + " " + ingredientName + 
               (notes != null && !notes.isEmpty() ? " (" + notes + ")" : "");
    }

    @Override
    public String toString() {
        return "RecipeIngredient{" +
                "recipeIngredientId=" + recipeIngredientId +
                ", ingredientName='" + ingredientName + '\'' +
                ", quantity=" + quantity +
                ", unit='" + unit + '\'' +
                '}';
    }
}
