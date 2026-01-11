package com.gustocraft.util;

import java.util.regex.Pattern;

/**
 * Input Validation Utility
 * Provides methods for validating and sanitizing user inputs
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class ValidationUtil {

    private static final Pattern EMAIL_PATTERN = 
        Pattern.compile("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    
    private static final Pattern USERNAME_PATTERN = 
        Pattern.compile("^[A-Za-z0-9_-]{3,20}$");

    /**
     * Validate email format
     * 
     * @param email Email to validate
     * @return true if valid email format
     */
    public static boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }
        return EMAIL_PATTERN.matcher(email.trim()).matches();
    }

    /**
     * Validate username format
     * 
     * @param username Username to validate
     * @return true if valid username format
     */
    public static boolean isValidUsername(String username) {
        if (username == null || username.trim().isEmpty()) {
            return false;
        }
        return USERNAME_PATTERN.matcher(username.trim()).matches();
    }

    /**
     * Check if string is empty or whitespace
     * 
     * @param str String to check
     * @return true if empty or whitespace
     */
    public static boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }

    /**
     * Sanitize string to prevent XSS attacks
     * 
     * @param input String to sanitize
     * @return Sanitized string with HTML entities escaped
     */
    public static String sanitizeInput(String input) {
        if (input == null) {
            return "";
        }
        return input.replaceAll("&", "&amp;")
                   .replaceAll("<", "&lt;")
                   .replaceAll(">", "&gt;")
                   .replaceAll("\"", "&quot;")
                   .replaceAll("'", "&#39;");
    }

    /**
     * Trim and sanitize input
     * 
     * @param input String to clean
     * @return Cleaned string
     */
    public static String cleanInput(String input) {
        if (input == null) {
            return "";
        }
        return sanitizeInput(input.trim());
    }

    /**
     * Validate positive integer
     * 
     * @param value Value to validate
     * @return true if valid positive integer
     */
    public static boolean isPositiveInteger(String value) {
        try {
            int num = Integer.parseInt(value);
            return num > 0;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    /**
     * Validate rating (1-5)
     * 
     * @param rating Rating value
     * @return true if valid rating
     */
    public static boolean isValidRating(int rating) {
        return rating >= 1 && rating <= 5;
    }

    /**
     * Validate recipe title
     * 
     * @param title Title to validate
     * @return true if valid
     */
    public static boolean isValidTitle(String title) {
        return title != null && title.trim().length() >= 3 && title.trim().length() <= 150;
    }
}
