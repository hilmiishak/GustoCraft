package com.gustocraft.servlet;

import com.gustocraft.dao.RecipeDAO;
import com.gustocraft.dao.FavoriteDAO;
import com.gustocraft.dao.ReviewDAO;
import com.gustocraft.model.Recipe;
import com.gustocraft.model.RecipeIngredient;
import com.gustocraft.model.Review;
import com.gustocraft.model.User;
import com.gustocraft.model.Favorite;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/recipe/*")
public class RecipeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RecipeDAO recipeDAO;
    private FavoriteDAO favoriteDAO;
    private ReviewDAO reviewDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        this.recipeDAO = new RecipeDAO();
        this.favoriteDAO = new FavoriteDAO();
        this.reviewDAO = new ReviewDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = extractAction(request.getPathInfo());
        switch (action) {
            case "view": viewRecipe(request, response); break;
            case "favorites": getFavorites(request, response); break;
            case "dashboard": getDashboard(request, response); break;
            case "edit": showEditForm(request, response); break;
            // NEW CASES
            case "myRecipes": listMyRecipes(request, response); break;
            case "create": showCreateForm(request, response); break;
            case "delete": deleteRecipe(request, response); break;
            
            default: response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = extractAction(request.getPathInfo());
        switch (action) {
            case "addReview": addReview(request, response); break;
            case "toggleFavorite": toggleFavorite(request, response); break;
            // NEW CASE
            case "save": saveRecipe(request, response); break;
            case "update": updateRecipe(request, response); break;
            default: response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void viewRecipe(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/views/search.jsp");
            return;
        }

        try {
            int recipeId = Integer.parseInt(idStr);

            // FIX: Increment count BEFORE fetching data so the user sees the live number
            recipeDAO.incrementViewCount(recipeId);

            Recipe recipe = recipeDAO.getRecipeById(recipeId);
            if (recipe == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            List<RecipeIngredient> ingredients = recipeDAO.getRecipeIngredients(recipeId);
            List<Review> reviews = reviewDAO.getReviewsByRecipe(recipeId);

            request.setAttribute("recipe", recipe);
            request.setAttribute("ingredients", ingredients);
            request.setAttribute("reviews", reviews);

            // --- SESSION & FAVORITE LOGIC ---
            HttpSession session = request.getSession(false);
            boolean isFavorited = false;
            Review userReview = null; // Important: Need to send this to JSP!

            Integer userId = null;
            
            // Robust check: Handle both User Object and User ID integer
            if (session != null) {
                if (session.getAttribute("user") != null) {
                    User user = (User) session.getAttribute("user");
                    userId = user.getUserId();
                } else if (session.getAttribute("userId") != null) {
                    userId = (Integer) session.getAttribute("userId");
                }
            }

            if (userId != null) {
                isFavorited = recipeDAO.isFavorited(userId, recipeId);
                userReview = reviewDAO.getUserReview(userId, recipeId); // Fetch the review!
            }

            request.setAttribute("isFavorited", isFavorited);
            request.setAttribute("userReview", userReview); // Send to JSP

            request.getRequestDispatcher("/views/recipe.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/views/search.jsp");
        }
    }

    private void toggleFavorite(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        response.setContentType("application/json");
        HttpSession session = request.getSession(false);
        
        Integer userId = null;
        if (session != null) {
            User userObj = (User) session.getAttribute("user");
            if (userObj != null) {
                userId = userObj.getUserId();
            } else {
                userId = (Integer) session.getAttribute("userId");
            }
        }

        if (userId == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Login required\"}");
            return;
        }

        try {
            int recipeId = Integer.parseInt(request.getParameter("recipeId"));
            boolean isFavorite = recipeDAO.isFavorited(userId, recipeId);
            boolean success;

            if (isFavorite) {
                success = favoriteDAO.removeFavorite(userId, recipeId);
                isFavorite = false; 
            } else {
                success = favoriteDAO.addFavorite(userId, recipeId);
                isFavorite = true; 
            }

            response.getWriter().write(String.format("{\"success\": %b, \"isFavorite\": %b}", success, isFavorite));
        } catch (Exception e) {
            response.getWriter().write("{\"success\": false, \"message\": \"Error\"}");
        }
    }

    private void addReview(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        Integer userId = null;
        if (session != null) {
            User user = (User) session.getAttribute("user");
            if (user != null) userId = user.getUserId();
            else userId = (Integer) session.getAttribute("userId");
        }

        if (userId == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }

        int recipeId = Integer.parseInt(request.getParameter("recipeId"));
        int rating = Integer.parseInt(request.getParameter("rating"));
        
        Review review = new Review();
        review.setUserId(userId);
        review.setRecipeId(recipeId);
        review.setRating(rating);
        review.setTitle(request.getParameter("title"));
        review.setComment(request.getParameter("comment"));

        reviewDAO.createReview(review);
        response.sendRedirect(request.getContextPath() + "/recipe/view?id=" + recipeId);
    }

    private void getFavorites(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        response.setContentType("application/json");
        HttpSession session = request.getSession(false);
        
        Integer userId = null;
        if (session != null) {
            User user = (User) session.getAttribute("user");
            if (user != null) userId = user.getUserId();
            else userId = (Integer) session.getAttribute("userId");
        }

        if (userId == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Login required\"}");
            return;
        }

        List<Favorite> favorites = favoriteDAO.getUserFavorites(userId);
        StringBuilder json = new StringBuilder("{\"success\": true, \"data\": [");
        
        for (int i = 0; i < favorites.size(); i++) {
            Favorite fav = favorites.get(i);
            Recipe recipe = recipeDAO.getRecipeById(fav.getRecipeId());
            
            if (recipe == null) continue;
            if (i > 0) json.append(",");
            
            String title = escapeJson(recipe.getTitle());
            String img = escapeJson(recipe.getImageUrl());
            String diff = escapeJson(recipe.getDifficulty());

            json.append("{")
                .append("\"recipeId\": ").append(recipe.getRecipeId()).append(",")
                .append("\"title\": \"").append(title).append("\",")
                .append("\"imageUrl\": \"").append(img).append("\",")
                .append("\"prepTime\": ").append(recipe.getPrepTimeMinutes()).append(",")
                .append("\"difficulty\": \"").append(diff).append("\",")
                .append("\"rating\": ").append(recipe.getAvgRating())
                .append("}");
        }
        json.append("]}");
        response.getWriter().write(json.toString());
    }

    private void checkIsFavorite(HttpServletRequest request, HttpServletResponse response) throws IOException {
        // Implementation for AJAX check if needed
        response.getWriter().write("{}");
    }

    // --- THIS IS THE MISSING METHOD ---
    private String escapeJson(String str) {
        if (str == null) return "";
        return str.replace("\\", "\\\\")
                  .replace("\"", "\\\"")
                  .replace("\n", "\\n")
                  .replace("\r", "\\r")
                  .replace("\t", "\\t");
    }

    private String extractAction(String pathInfo) {
        return (pathInfo == null || pathInfo.length() <= 1) ? "" : pathInfo.substring(1);
    }
    /**
     * Get Dashboard Data (Stats + Recommendations)
     */
    private void getDashboard(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        HttpSession session = request.getSession(false);
        Integer userId = null;
        String username = "Chef";
        
        if (session != null) {
            if (session.getAttribute("user") != null) {
                User user = (User) session.getAttribute("user");
                userId = user.getUserId();
                username = user.getUsername();
            } else if (session.getAttribute("userId") != null) {
                userId = (Integer) session.getAttribute("userId");
                if (session.getAttribute("username") != null) {
                    username = (String) session.getAttribute("username");
                }
            }
        }
        
        if (userId == null) {
            response.getWriter().write("{\"success\": false, \"message\": \"Login required\"}");
            return;
        }

        int favCount = favoriteDAO.getUserFavorites(userId).size();
        
        // FIX: Changed back to Total Site Recipes (e.g., 301) instead of just yours
        int recipeCount = recipeDAO.getRecipeCount(); 
        
        int reviewCount = reviewDAO.getReviewCountByUser(userId); 
        int viewCount = recipeDAO.getTotalViewsForAuthor(userId);

        List<Recipe> recommended = recipeDAO.getPopularRecipes(4);
        List<Recipe> recent = recipeDAO.searchRecipes("", 4); 

        StringBuilder json = new StringBuilder();
        json.append("{");
        json.append("\"success\": true,");
        json.append("\"data\": {");
        json.append("\"username\": \"").append(escapeJson(username)).append("\",");
        json.append("\"favoriteCount\": ").append(favCount).append(",");
        json.append("\"viewCount\": ").append(viewCount).append(",");
        json.append("\"reviewCount\": ").append(reviewCount).append(",");
        json.append("\"recipeCount\": ").append(recipeCount).append(",");
        
        json.append("\"recommended\": [");
        for (int i = 0; i < recommended.size(); i++) {
            if (i > 0) json.append(",");
            json.append(recipeToJson(recommended.get(i)));
        }
        json.append("],");

        json.append("\"recent\": [");
        for (int i = 0; i < recent.size(); i++) {
            if (i > 0) json.append(",");
            json.append(recipeToJson(recent.get(i)));
        }
        json.append("]");
        json.append("}}");

        response.getWriter().write(json.toString());
    }

    // Helper to format a single recipe for JSON
    private String recipeToJson(Recipe r) {
        return String.format(
            "{\"id\": %d, \"name\": \"%s\", \"rating\": %.1f, \"prepTime\": %d, \"image\": \"%s\"}",
            r.getRecipeId(), 
            escapeJson(r.getTitle()), 
            r.getAvgRating(), 
            r.getPrepTimeMinutes(), 
            escapeJson(r.getImageUrl())
        );
    }
    private void listMyRecipes(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }
        List<Recipe> myRecipes = recipeDAO.getRecipesByAuthor(user.getUserId());
        request.setAttribute("myRecipes", myRecipes);
        request.getRequestDispatcher("/views/my-recipes.jsp").forward(request, response);
    }

    // 2. Show the Create Form
    private void showCreateForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }
        request.getRequestDispatcher("/views/recipe-form.jsp").forward(request, response);
    }

    // 3. Save (Create) the Recipe
    private void saveRecipe(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }

        Recipe r = new Recipe();
        r.setTitle(request.getParameter("title"));
        // Simple slug generation: "My Recipe" -> "my-recipe"
        r.setSlug(r.getTitle().toLowerCase().replace(" ", "-") + "-" + System.currentTimeMillis()); 
        r.setDescription(request.getParameter("description"));
        r.setInstructions(request.getParameter("instructions"));
        r.setImageUrl(request.getParameter("imageUrl")); // User pastes a URL
        if(r.getImageUrl() == null || r.getImageUrl().isEmpty()) r.setImageUrl("https://placehold.co/600x400?text=No+Image");
        
        r.setPrepTimeMinutes(Integer.parseInt(request.getParameter("prepTime")));
        r.setCookTimeMinutes(Integer.parseInt(request.getParameter("cookTime")));
        r.setServings(Integer.parseInt(request.getParameter("servings")));
        r.setDifficulty(request.getParameter("difficulty"));
        r.setCuisine(request.getParameter("cuisine"));
        
        r.setAuthorId(user.getUserId()); // LINK TO USER
        
        recipeDAO.createRecipe(r);
        
        response.sendRedirect(request.getContextPath() + "/recipe/myRecipes");
    }

    // 4. Delete Recipe
    private void deleteRecipe(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }
        int id = Integer.parseInt(request.getParameter("id"));
        recipeDAO.deleteRecipe(id, user.getUserId()); // Only deletes if they own it
        response.sendRedirect(request.getContextPath() + "/recipe/myRecipes");
    }

    // Helper to get User cleanly
    private User getSessionUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            // 1. Check for full User object
            if (session.getAttribute("user") != null) {
                return (User) session.getAttribute("user");
            } 
            // 2. Check for just userId (and reconstruct a partial User)
            else if (session.getAttribute("userId") != null) {
                User user = new User();
                user.setUserId((Integer) session.getAttribute("userId"));
                // Try to get username if available, else default
                if (session.getAttribute("username") != null) {
                    user.setUsername((String) session.getAttribute("username"));
                } else {
                    user.setUsername("Chef"); 
                }
                return user;
            }
        }
        return null;
    }
    // 1. Show Edit Form (Load existing data)
    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }
        
        int id = Integer.parseInt(request.getParameter("id"));
        Recipe recipe = recipeDAO.getRecipeById(id);

        // Security Check: Only let them edit if they are the author!
        if (recipe != null && recipe.getAuthorId() == user.getUserId()) {
            request.setAttribute("recipe", recipe); // Send recipe to form
            request.getRequestDispatcher("/views/recipe-form.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/recipe/myRecipes");
        }
    }

    // 2. Process Update
    private void updateRecipe(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = getSessionUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/views/login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("recipeId"));
            
            // STEP 1: Fetch the original recipe to preserve hidden data
            Recipe original = recipeDAO.getRecipeById(id);
            
            if (original == null) {
                response.sendRedirect(request.getContextPath() + "/recipe/myRecipes");
                return;
            }

            // Create updated object
            Recipe r = new Recipe();
            r.setRecipeId(id);
            
            // Update fields from Form
            r.setTitle(request.getParameter("title"));
            r.setDescription(request.getParameter("description"));
            r.setInstructions(request.getParameter("instructions"));
            r.setImageUrl(request.getParameter("imageUrl"));
            r.setPrepTimeMinutes(Integer.parseInt(request.getParameter("prepTime")));
            r.setCookTimeMinutes(Integer.parseInt(request.getParameter("cookTime")));
            r.setServings(Integer.parseInt(request.getParameter("servings")));
            r.setDifficulty(request.getParameter("difficulty"));
            r.setCuisine(request.getParameter("cuisine"));
            
            // STEP 2: Preserve Critical Data (Fixes the SQL Crash)
            r.setCategoryId(original.getCategoryId()); // Keep the old category!
            r.setAuthorId(original.getAuthorId());     // Keep the author!
            
            // Preserve other fields
            r.setFeatured(original.isFeatured());
            r.setVegetarian(original.isVegetarian()); 
            r.setVegan(original.isVegan());
            r.setGlutenFree(original.isGlutenFree());
            r.setCaloriesPerServing(original.getCaloriesPerServing());

            recipeDAO.updateRecipe(r);
            
            response.sendRedirect(request.getContextPath() + "/recipe/myRecipes");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Error updating recipe");
        }
    }
}