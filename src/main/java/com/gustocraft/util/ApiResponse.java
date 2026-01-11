package com.gustocraft.util;

/**
 * API Response Wrapper
 * Standard response format for API endpoints
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class ApiResponse {
    private boolean success;
    private String message;
    private Object data;
    private int statusCode;

    // Constructors
    public ApiResponse() {
    }

    public ApiResponse(boolean success, String message, Object data, int statusCode) {
        this.success = success;
        this.message = message;
        this.data = data;
        this.statusCode = statusCode;
    }

    // Static factory methods
    public static ApiResponse success(Object data) {
        return new ApiResponse(true, "Success", data, 200);
    }

    public static ApiResponse success(String message, Object data) {
        return new ApiResponse(true, message, data, 200);
    }

    public static ApiResponse error(String message) {
        return new ApiResponse(false, message, null, 400);
    }

    public static ApiResponse error(String message, int statusCode) {
        return new ApiResponse(false, message, null, statusCode);
    }

    // Getters and Setters
    public boolean isSuccess() { return success; }
    public void setSuccess(boolean success) { this.success = success; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public Object getData() { return data; }
    public void setData(Object data) { this.data = data; }

    public int getStatusCode() { return statusCode; }
    public void setStatusCode(int statusCode) { this.statusCode = statusCode; }
}
