package com.gustocraft.model;

import java.io.Serializable;

/**
 * Ingredient Entity Model
 * Represents an ingredient that can be used in recipes
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class Ingredient implements Serializable {
    private static final long serialVersionUID = 1L;

    private int ingredientId;
    private String name;
    private String category;
    private String unit;
    private Double caloriesPer100g;
    private String imageUrl;
    private boolean isCommon;

    // Constructors
    public Ingredient() {
    }

    public Ingredient(int ingredientId, String name, String category, String unit) {
        this.ingredientId = ingredientId;
        this.name = name;
        this.category = category;
        this.unit = unit;
    }

    public Ingredient(String name, String category, String unit, Double caloriesPer100g) {
        this.name = name;
        this.category = category;
        this.unit = unit;
        this.caloriesPer100g = caloriesPer100g;
    }

    // Getters and Setters
    public int getIngredientId() { return ingredientId; }
    public void setIngredientId(int ingredientId) { this.ingredientId = ingredientId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getUnit() { return unit; }
    public void setUnit(String unit) { this.unit = unit; }

    public Double getCaloriesPer100g() { return caloriesPer100g; }
    public void setCaloriesPer100g(Double caloriesPer100g) { this.caloriesPer100g = caloriesPer100g; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public boolean isCommon() { return isCommon; }
    public void setCommon(boolean common) { isCommon = common; }

    @Override
    public String toString() {
        return "Ingredient{" +
                "ingredientId=" + ingredientId +
                ", name='" + name + '\'' +
                ", category='" + category + '\'' +
                ", unit='" + unit + '\'' +
                '}';
    }
}
