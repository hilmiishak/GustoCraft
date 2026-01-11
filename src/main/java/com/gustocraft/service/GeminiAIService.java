package com.gustocraft.service;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import io.github.cdimascio.dotenv.Dotenv;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * Gemini AI Integration Service
 * Handles interactions with Google Gemini API securely using Environment Variables.
 */
public class GeminiAIService {

    // Configuration - Smart Loader (Checks System Env first, then .env file)
    private static final String API_KEY = loadApiKey();
    
    private static final String API_URL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";
    private static final int TIMEOUT = 30000;

    /**
     * Helper to safely load API Key from multiple sources
     */
    private static String loadApiKey() {
        // 1. Try System Environment (Production / PowerShell session)
        String key = System.getenv("GEMINI_API_KEY");
        
        // 2. If null, try loading from .env file (Local Dev)
        if (key == null || key.trim().isEmpty()) {
            try {
                // ignoreIfMissing prevents errors if .env doesn't exist (e.g. in production)
                Dotenv dotenv = Dotenv.configure().ignoreIfMissing().load();
                key = dotenv.get("GEMINI_API_KEY");
            } catch (Exception e) {
                System.err.println("Warning: Could not load .env file: " + e.getMessage());
            }
        }
        return key;
    }

    /**
     * Generate recipe suggestion based on available ingredients
     */
    public String suggestRecipe(List<String> ingredients) {
        String prompt = buildRecipeSuggestionPrompt(ingredients);
        return callGeminiAPI(prompt);
    }

    /**
     * Get cooking guidance for a specific recipe
     */
    public String getCookingGuidance(String recipeName, String question) {
        String prompt = String.format(
            "I'm cooking '%s' and have a question: %s\n" +
            "Please provide practical cooking guidance, tips, and advice. Keep response concise and actionable.",
            recipeName, question
        );
        return callGeminiAPI(prompt);
    }

    /**
     * Get ingredient substitution recommendations
     */
    public String getIngredientSubstitutes(String originalIngredient, String reason) {
        String prompt = String.format(
            "I need a substitute for '%s' (reason: %s) in cooking.\n" +
            "Suggest 3-5 suitable alternatives with brief explanations of how to use them. " +
            "Include ratios if applicable.",
            originalIngredient, reason
        );
        return callGeminiAPI(prompt);
    }

    /**
     * General cooking chatbot response
     */
    public String chatResponse(String message) {
        String prompt = String.format(
            "You are a helpful cooking assistant for a recipe recommendation app. " +
            "User message: %s\n" +
            "Provide helpful, concise cooking advice. If asking about a specific recipe, " +
            "ask for clarification if needed.",
            message
        );
        return callGeminiAPI(prompt);
    }

    /**
     * Generate meal plan recommendations
     */
    public String generateMealPlan(String dietaryRestrictions, int days) {
        String prompt = String.format(
            "Create a %d-day meal plan with the following dietary restrictions: %s\n" +
            "Include breakfast, lunch, and dinner for each day. Keep meals practical and balanced.",
            days, dietaryRestrictions.isEmpty() ? "None" : dietaryRestrictions
        );
        return callGeminiAPI(prompt);
    }

    // --- Core API Methods ---

    private String callGeminiAPI(String prompt) {
        if (!isAPIKeyConfigured()) {
            return getDefaultResponse();
        }

        try {
            URL url = new URL(API_URL + "?key=" + API_KEY);
            HttpURLConnection connection = (HttpURLConnection) url.openConnection();
            
            // Configure request
            connection.setRequestMethod("POST");
            connection.setRequestProperty("Content-Type", "application/json");
            connection.setConnectTimeout(TIMEOUT);
            connection.setReadTimeout(TIMEOUT);
            connection.setDoOutput(true);

            // Build request body
            JsonObject requestBody = buildRequestBody(prompt);
            String jsonInput = requestBody.toString();

            // Send request
            try (OutputStream os = connection.getOutputStream()) {
                byte[] input = jsonInput.getBytes(StandardCharsets.UTF_8);
                os.write(input, 0, input.length);
            }

            // Handle response
            int responseCode = connection.getResponseCode();
            if (responseCode == HttpURLConnection.HTTP_OK) {
                return parseGeminiResponse(connection.getInputStream());
            } else {
                System.err.println("Gemini API error code: " + responseCode);
                return getErrorResponse(responseCode);
            }

        } catch (java.net.SocketTimeoutException e) {
            System.err.println("Gemini API timeout: " + e.getMessage());
            return "The AI service is taking too long to respond. Please try again.";
        } catch (Exception e) {
            System.err.println("Error calling Gemini API: " + e.getMessage());
            e.printStackTrace();
            return "Sorry, I encountered an error. Please try again later.";
        }
    }

    private JsonObject buildRequestBody(String prompt) {
        JsonObject requestBody = new JsonObject();
        
        JsonArray contentsArray = new JsonArray();
        JsonObject content = new JsonObject();
        
        JsonArray partsArray = new JsonArray();
        JsonObject part = new JsonObject();
        part.addProperty("text", prompt);
        partsArray.add(part);
        
        content.add("parts", partsArray);
        contentsArray.add(content);
        
        requestBody.add("contents", contentsArray);
        
        // Add generation configuration
        JsonObject generationConfig = new JsonObject();
        generationConfig.addProperty("temperature", 0.7);
        generationConfig.addProperty("topK", 40);
        generationConfig.addProperty("topP", 0.95);
        generationConfig.addProperty("maxOutputTokens", 1024);
        requestBody.add("generationConfig", generationConfig);
        
        return requestBody;
    }

    private String parseGeminiResponse(InputStream inputStream) throws IOException {
        StringBuilder responseText = new StringBuilder();
        
        try (BufferedReader reader = new BufferedReader(
                new InputStreamReader(inputStream, StandardCharsets.UTF_8))) {
            
            String line;
            StringBuilder jsonResponse = new StringBuilder();
            while ((line = reader.readLine()) != null) {
                jsonResponse.append(line);
            }
            
            // Parse JSON response
            JsonObject jsonObject = JsonParser.parseString(jsonResponse.toString()).getAsJsonObject();
            
            if (jsonObject.has("candidates")) {
                JsonArray candidates = jsonObject.getAsJsonArray("candidates");
                if (candidates.size() > 0) {
                    JsonObject candidate = candidates.get(0).getAsJsonObject();
                    if (candidate.has("content")) {
                        JsonObject contentObj = candidate.getAsJsonObject("content");
                        if (contentObj.has("parts")) {
                            JsonArray parts = contentObj.getAsJsonArray("parts");
                            if (parts.size() > 0) {
                                JsonObject partObj = parts.get(0).getAsJsonObject();
                                if (partObj.has("text")) {
                                    return partObj.get("text").getAsString();
                                }
                            }
                        }
                    }
                }
            }
        }
        return "Unable to process response from AI service.";
    }

    // --- Helper Prompt Builders ---

    private String buildRecipeGenerationPrompt(List<String> ingredients) {
        // Simple prompt builder to avoid compilation errors
        return "Generate recipe for: " + String.join(", ", ingredients);
    }
    
    private String buildRecipeSuggestionPrompt(List<String> ingredients) {
        return "Suggest recipes for: " + String.join(", ", ingredients);
    }

    public String generateRecipeFromIngredients(List<String> ingredients) {
        return callGeminiAPI(buildRecipeGenerationPrompt(ingredients));
    }

    public String explainRecommendation(String recipeTitle, List<String> userIngredients, 
                                      double matchPercentage, double rating, String difficulty) {
        String prompt = "Explain why " + recipeTitle + " is good.";
        return callGeminiAPI(prompt);
    }

    private boolean isAPIKeyConfigured() {
        return API_KEY != null && !API_KEY.trim().isEmpty();
    }

    private String getDefaultResponse() {
        return "The AI assistant is currently unavailable. Please try again later.";
    }

    private String getErrorResponse(int responseCode) {
        return "Error: " + responseCode;
    }
}