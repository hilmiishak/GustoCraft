package com.gustocraft.servlet;

import com.gustocraft.service.RecipeRecommendationService;
import com.gustocraft.service.GeminiAIService;
import com.gustocraft.dao.RecipeDAO;
import com.gustocraft.dao.IngredientDAO;
import com.gustocraft.model.Ingredient;
import com.gustocraft.model.Recipe;
import com.gustocraft.model.RecipeMatch;
import com.google.gson.Gson;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@WebServlet("/search/*")
public class SearchServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RecipeDAO recipeDAO;
    private IngredientDAO ingredientDAO;
    private RecipeRecommendationService recommendationService;
    private GeminiAIService geminiService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        super.init();
        this.recipeDAO = new RecipeDAO();
        this.ingredientDAO = new IngredientDAO();
        this.recommendationService = new RecipeRecommendationService();
        this.geminiService = new GeminiAIService();
        this.gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = extractAction(request.getPathInfo());

        switch (action) {
            case "byIngredients":
                searchByIngredients(request, response);
                break;
            case "generateRecipe":
                generateRecipeWithAI(request, response);
                break;
            case "explainRecipe":
                explainRecommendation(request, response);
                break;
            case "byText":
                searchByText(request, response);
                break;
            case "suggest":
                suggestIngredients(request, response);
                break;
            default:
                request.getRequestDispatcher("/views/search.jsp").forward(request, response);
        }
    }

    /**
     * PRIMARY SEARCH - Database-driven ingredient matching
     */
    private void searchByIngredients(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String ingredientsParam = request.getParameter("ingredients");
        
        if (ingredientsParam == null || ingredientsParam.trim().isEmpty()) {
            request.setAttribute("error", "Please enter ingredients");
            request.getRequestDispatcher("/views/search.jsp").forward(request, response);
            return;
        }

        List<String> userIngredients = Arrays.stream(ingredientsParam.split(","))
            .map(String::trim)
            .filter(s -> !s.isEmpty())
            .collect(Collectors.toList());

        List<RecipeMatch> recommendations = recommendationService.getRecommendations(userIngredients);

        List<Map<String, Object>> results = new ArrayList<>();
        for (RecipeMatch match : recommendations) {
            Recipe recipe = match.getRecipe();
            Map<String, Object> map = new HashMap<>();
            
            // Basic Info
            map.put("recipeId", recipe.getRecipeId());
            map.put("title", recipe.getTitle());
            map.put("slug", recipe.getSlug());
            map.put("imageUrl", recipe.getImageUrl());
            
            // Match Info
            map.put("matchPercentage", Math.round(match.getMatchPercentage()));
            map.put("matchedIngredients", match.getMatchedIngredients());
            map.put("totalIngredients", match.getTotalIngredients());
            map.put("score", Math.round(match.getScore()));
            
            // *** FIX: Changed keys to match JSP variables ***
            map.put("avgRating", recipe.getAvgRating()); // Was "rating"
            map.put("difficulty", recipe.getDifficulty());
            map.put("prepTime", recipe.getPrepTimeMinutes());
            map.put("cookTime", recipe.getCookTimeMinutes());
            map.put("totalTimeMinutes", recipe.getPrepTimeMinutes() + recipe.getCookTimeMinutes()); // Was "totalTime"
            
            results.add(map);
        }

        request.setAttribute("results", results);
        request.setAttribute("userIngredients", String.join(", ", userIngredients));
        request.setAttribute("hasResults", !results.isEmpty());
        request.setAttribute("resultCount", results.size());
        request.setAttribute("searchType", "ingredients");
        request.getRequestDispatcher("/views/search.jsp").forward(request, response);
    }

    /**
     * Full-text search for recipes
     */
    private void searchByText(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String query = request.getParameter("query");
        if (query == null || query.trim().isEmpty()) {
            request.setAttribute("error", "Please enter a search term");
            request.getRequestDispatcher("/views/search.jsp").forward(request, response);
            return;
        }

        List<Recipe> rawResults = recipeDAO.searchRecipes(query, 50);
        
        // *** FIX: Convert to Map to ensure JSP compatibility ***
        List<Map<String, Object>> results = new ArrayList<>();
        for (Recipe recipe : rawResults) {
            Map<String, Object> map = new HashMap<>();
            map.put("recipeId", recipe.getRecipeId());
            map.put("title", recipe.getTitle());
            map.put("slug", recipe.getSlug());
            map.put("imageUrl", recipe.getImageUrl());
            
            // For text search, match stats are null/0
            map.put("matchPercentage", 0);
            
            // Fix Keys
            map.put("avgRating", recipe.getAvgRating());
            map.put("difficulty", recipe.getDifficulty());
            map.put("totalTimeMinutes", recipe.getPrepTimeMinutes() + recipe.getCookTimeMinutes());
            
            results.add(map);
        }

        request.setAttribute("results", results);
        request.setAttribute("searchType", "text");
        request.setAttribute("searchQuery", query);
        request.setAttribute("resultCount", results.size());
        request.setAttribute("hasResults", !results.isEmpty()); // Added this for consistency
        request.getRequestDispatcher("/views/search.jsp").forward(request, response);
    }

    // ... (Keep existing generateRecipeWithAI, explainRecommendation, suggestIngredients, extractAction methods exactly as they were) ...
    
    private void generateRecipeWithAI(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        Map<String, Object> jsonResponse = new HashMap<>();
        try {
            String ingredientsParam = request.getParameter("ingredients");
            if (ingredientsParam == null || ingredientsParam.trim().isEmpty()) {
                jsonResponse.put("success", false);
                jsonResponse.put("message", "No ingredients provided");
                response.getWriter().write(gson.toJson(jsonResponse));
                return;
            }
            List<String> ingredients = Arrays.stream(ingredientsParam.split(",")).map(String::trim).filter(s -> !s.isEmpty()).collect(Collectors.toList());
            String aiRecipe = geminiService.generateRecipeFromIngredients(ingredients);
            jsonResponse.put("success", true);
            jsonResponse.put("recipe", aiRecipe);
            jsonResponse.put("source", "AI Generated");
        } catch (Exception e) {
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Failed to generate recipe: " + e.getMessage());
        }
        response.getWriter().write(gson.toJson(jsonResponse));
    }

    private void explainRecommendation(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        Map<String, Object> jsonResponse = new HashMap<>();
        try {
            int recipeId = Integer.parseInt(request.getParameter("recipeId"));
            String ingredientsParam = request.getParameter("ingredients");
            double matchPercentage = Double.parseDouble(request.getParameter("matchPercentage"));
            Recipe recipe = recipeDAO.getRecipeById(recipeId);
            if (recipe == null) {
                jsonResponse.put("success", false);
                jsonResponse.put("message", "Recipe not found");
                response.getWriter().write(gson.toJson(jsonResponse));
                return;
            }
            List<String> userIngredients = Arrays.stream(ingredientsParam.split(",")).map(String::trim).filter(s -> !s.isEmpty()).collect(Collectors.toList());
            String explanation = geminiService.explainRecommendation(recipe.getTitle(), userIngredients, matchPercentage, recipe.getAvgRating(), recipe.getDifficulty());
            jsonResponse.put("success", true);
            jsonResponse.put("explanation", explanation);
        } catch (Exception e) {
            jsonResponse.put("success", false);
            jsonResponse.put("message", "Failed to generate explanation: " + e.getMessage());
        }
        response.getWriter().write(gson.toJson(jsonResponse));
    }

    private void suggestIngredients(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String query = request.getParameter("q");
        List<Ingredient> suggestions = new ArrayList<>();
        if (query != null && !query.isEmpty()) {
            suggestions = ingredientDAO.searchIngredients(query);
            if (suggestions.size() > 10) {
                suggestions = suggestions.subList(0, 10);
            }
        }
        response.setContentType("application/json");
        response.getWriter().write(gson.toJson(suggestions));
    }

    private String extractAction(String pathInfo) {
        if (pathInfo == null || pathInfo.equals("/")) return "default";
        String action = pathInfo.substring(1);
        if (action.contains("/")) action = action.substring(0, action.indexOf("/"));
        return action;
    }
}