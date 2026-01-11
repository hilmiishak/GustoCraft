package com.gustocraft.service;

import com.gustocraft.dao.RecipeDAO;
import com.gustocraft.dao.IngredientDAO;
import com.gustocraft.model.Recipe;
import com.gustocraft.model.RecipeMatch;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Recipe Recommendation Service
 * Core business logic for hybrid recommendation system
 * Uses database-driven matching with AI enhancement
 * 
 * @author Gustocraft Development Team
 * @version 2.0 (Hybrid System)
 */
public class RecipeRecommendationService {

    private RecipeDAO recipeDAO;
    private IngredientDAO ingredientDAO;
    
    // Ranking weights (must sum to 1.0)
    private static final double MATCH_WEIGHT = 0.50;      // 50% - Ingredient match
    private static final double RATING_WEIGHT = 0.30;     // 30% - Recipe rating
    private static final double POPULARITY_WEIGHT = 0.20; // 20% - View count

    public RecipeRecommendationService() {
        this.recipeDAO = new RecipeDAO();
        this.ingredientDAO = new IngredientDAO();
    }

    /**
     * Get ranked recipe recommendations based on user ingredients
     * PRIMARY RECOMMENDATION ENGINE - Database-driven
     * 
     * @param userIngredients List of ingredient names from user
     * @return Ranked list of recipe matches
     */
    public List<RecipeMatch> getRecommendations(List<String> userIngredients) {
        
        if (userIngredients == null || userIngredients.isEmpty()) {
            return Collections.emptyList();
        }
        
        // Clean ingredient names
        List<String> cleanedIngredients = userIngredients.stream()
            .map(String::trim)
            .map(String::toLowerCase)
            .filter(s -> !s.isEmpty())
            .distinct()
            .collect(Collectors.toList());
        
        if (cleanedIngredients.isEmpty()) {
            return Collections.emptyList();
        }
        
        // Get ingredient IDs from names
        List<Integer> ingredientIds = ingredientDAO.getIngredientIdsByNames(cleanedIngredients);
        
        if (ingredientIds.isEmpty()) {
            return Collections.emptyList();
        }
        
        // Query database for matching recipes
        List<RecipeMatch> matches = recipeDAO.findRecipesByIngredients(ingredientIds);
        
        if (matches.isEmpty()) {
            return Collections.emptyList();
        }
        
        // Calculate match percentage and score for each recipe
        for (RecipeMatch match : matches) {
            match.calculateMatchPercentage();
            double score = calculateScore(match);
            match.setScore(score);
        }
        
        // Sort by score (descending)
        matches.sort((a, b) -> Double.compare(b.getScore(), a.getScore()));
        
        return matches;
    }
    
    /**
     * Calculate weighted recommendation score
     * Score formula: (match% × 0.5) + (rating × 0.3) + (popularity × 0.2)
     * 
     * @param match RecipeMatch with calculated match percentage
     * @return Score between 0-100
     */
    public double calculateScore(RecipeMatch match) {
        
        Recipe recipe = match.getRecipe();
        
        // Component 1: Match percentage (0-100 → 0-1)
        double matchScore = match.getMatchPercentage() / 100.0;
        
        // Component 2: Recipe rating (0-5 stars → 0-1)
        double ratingScore = recipe.getAvgRating() / 5.0;
        
        // Component 3: Popularity (logarithmic scale for view count)
        // log10(1000 views) ≈ 3, log10(10000 views) ≈ 4
        double viewCount = Math.max(1, recipe.getViewCount());
        double popularityScore = Math.min(1.0, Math.log10(viewCount) / 4.0);
        
        // Weighted sum
        double score = (matchScore * MATCH_WEIGHT) +
                       (ratingScore * RATING_WEIGHT) +
                       (popularityScore * POPULARITY_WEIGHT);
        
        return score * 100; // Convert to 0-100 scale
    }
    
    /**
     * Get top N recommendations
     * 
     * @param userIngredients List of ingredient names
     * @param limit Maximum number of recommendations
     * @return Top N ranked recipes
     */
    public List<RecipeMatch> getTopRecommendations(List<String> userIngredients, int limit) {
        List<RecipeMatch> allRecommendations = getRecommendations(userIngredients);
        
        if (allRecommendations.size() <= limit) {
            return allRecommendations;
        }
        
        return allRecommendations.subList(0, limit);
    }
    
    /**
     * Filter recommendations by difficulty level
     * 
     * @param matches List of recipe matches
     * @param difficulty Difficulty level (Easy, Medium, Hard)
     * @return Filtered list
     */
    public List<RecipeMatch> filterByDifficulty(List<RecipeMatch> matches, String difficulty) {
        return matches.stream()
            .filter(m -> m.getRecipe().getDifficulty().equalsIgnoreCase(difficulty))
            .collect(Collectors.toList());
    }
    
    /**
     * Filter recommendations by minimum match percentage
     * 
     * @param matches List of recipe matches
     * @param minMatchPercentage Minimum percentage (e.g., 50.0)
     * @return Filtered list
     */
    public List<RecipeMatch> filterByMinMatch(List<RecipeMatch> matches, double minMatchPercentage) {
        return matches.stream()
            .filter(m -> m.getMatchPercentage() >= minMatchPercentage)
            .collect(Collectors.toList());
    }
}
