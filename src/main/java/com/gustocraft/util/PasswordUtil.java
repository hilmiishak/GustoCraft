package com.gustocraft.util;

import org.mindrot.jbcrypt.BCrypt;

/**
 * Password Security Utility
 * Handles password hashing and verification using BCrypt algorithm
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class PasswordUtil {

    private static final int SALT_ROUNDS = 10;

    /**
     * Hash a password using BCrypt algorithm
     * 
     * @param password Plain text password
     * @return Hashed password
     */
    public static String hashPassword(String password) {
        if (password == null || password.isEmpty()) {
            throw new IllegalArgumentException("Password cannot be null or empty");
        }
        return BCrypt.hashpw(password, BCrypt.gensalt(SALT_ROUNDS));
    }

    /**
     * Verify a plain text password against a hashed password
     * 
     * @param password Plain text password to verify
     * @param hash Hashed password from database
     * @return true if password matches, false otherwise
     */
    public static boolean checkPassword(String password, String hash) {
        if (password == null || hash == null) {
            return false;
        }
        return BCrypt.checkpw(password, hash);
    }

    /**
     * Validate password strength
     * Requirements: At least 8 characters, 1 uppercase, 1 lowercase, 1 digit, 1 special char
     * 
     * @param password Password to validate
     * @return true if password meets strength requirements
     */
    public static boolean isStrongPassword(String password) {
        if (password == null || password.length() < 8) {
            return false;
        }
        
        boolean hasUppercase = password.matches(".*[A-Z].*");
        boolean hasLowercase = password.matches(".*[a-z].*");
        boolean hasDigit = password.matches(".*\\d.*");
        boolean hasSpecial = password.matches(".*[!@#$%^&*()_+\\-=\\[\\]{};':\"\\\\|,.<>?].*");
        
        return hasUppercase && hasLowercase && hasDigit && hasSpecial;
    }
}
