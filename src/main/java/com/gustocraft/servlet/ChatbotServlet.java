package com.gustocraft.servlet;

import com.gustocraft.service.GeminiAIService;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

/**
 * Chatbot Servlet
 * Handles AI chatbot interactions for cooking assistance
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
@WebServlet("/chatbot/*")
public class ChatbotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private GeminiAIService aiService;
    private Gson gson;

    @Override
    public void init() throws ServletException {
        super.init();
        this.aiService = new GeminiAIService();
        this.gson = new Gson();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = extractAction(request.getPathInfo());

        switch (action) {
            case "chat":
                handleChat(request, response);
                break;
            case "suggest":
                handleRecipeSuggestion(request, response);
                break;
            case "guidance":
                handleCookingGuidance(request, response);
                break;
            case "substitute":
                handleSubstitution(request, response);
                break;
            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    /**
     * General chatbot conversation
     */
    private void handleChat(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String message = request.getParameter("message");
        if (message == null || message.trim().isEmpty()) {
            sendJsonError(response, "Message cannot be empty");
            return;
        }

        // Get AI response
        String aiResponse = aiService.chatResponse(message);

        // Build response
        JsonObject jsonResponse = new JsonObject();
        jsonResponse.addProperty("success", true);
        jsonResponse.addProperty("message", aiResponse);
        jsonResponse.addProperty("timestamp", System.currentTimeMillis());

        response.setContentType("application/json");
        response.getWriter().write(jsonResponse.toString());
    }

    /**
     * Get recipe suggestions based on ingredients
     */
    private void handleRecipeSuggestion(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String ingredientsParam = request.getParameter("ingredients");
        if (ingredientsParam == null || ingredientsParam.trim().isEmpty()) {
            sendJsonError(response, "Ingredients required");
            return;
        }

        // Parse ingredients
        List<String> ingredients = Arrays.asList(ingredientsParam.split(","));
        for (int i = 0; i < ingredients.size(); i++) {
            ingredients.set(i, ingredients.get(i).trim());
        }

        // Get suggestions
        String suggestions = aiService.suggestRecipe(ingredients);

        // Build response
        JsonObject jsonResponse = new JsonObject();
        jsonResponse.addProperty("success", true);
        jsonResponse.addProperty("suggestions", suggestions);

        response.setContentType("application/json");
        response.getWriter().write(jsonResponse.toString());
    }

    /**
     * Get cooking guidance
     */
    private void handleCookingGuidance(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String recipeName = request.getParameter("recipe");
        String question = request.getParameter("question");

        if (recipeName == null || recipeName.trim().isEmpty() ||
            question == null || question.trim().isEmpty()) {
            sendJsonError(response, "Recipe and question are required");
            return;
        }

        // Get guidance
        String guidance = aiService.getCookingGuidance(recipeName, question);

        // Build response
        JsonObject jsonResponse = new JsonObject();
        jsonResponse.addProperty("success", true);
        jsonResponse.addProperty("guidance", guidance);

        response.setContentType("application/json");
        response.getWriter().write(jsonResponse.toString());
    }

    /**
     * Get ingredient substitution recommendations
     */
    private void handleSubstitution(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        
        String ingredient = request.getParameter("ingredient");
        String reason = request.getParameter("reason");

        if (ingredient == null || ingredient.trim().isEmpty()) {
            sendJsonError(response, "Ingredient is required");
            return;
        }

        reason = reason != null ? reason.trim() : "cooking";

        // Get substitutes
        String substitutes = aiService.getIngredientSubstitutes(ingredient, reason);

        // Build response
        JsonObject jsonResponse = new JsonObject();
        jsonResponse.addProperty("success", true);
        jsonResponse.addProperty("substitutes", substitutes);

        response.setContentType("application/json");
        response.getWriter().write(jsonResponse.toString());
    }

    /**
     * Send JSON error response
     */
    private void sendJsonError(HttpServletResponse response, String message) throws IOException {
        JsonObject error = new JsonObject();
        error.addProperty("success", false);
        error.addProperty("error", message);

        response.setContentType("application/json");
        response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        response.getWriter().write(error.toString());
    }

    private String extractAction(String pathInfo) {
        if (pathInfo == null || pathInfo.length() <= 1) {
            return "";
        }
        return pathInfo.substring(1);
    }
}
