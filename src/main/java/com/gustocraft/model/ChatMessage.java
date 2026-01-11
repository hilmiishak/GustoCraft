package com.gustocraft.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * ChatMessage Entity Model
 * Represents a message in the AI chatbot conversation
 * 
 * @author Gustocraft Development Team
 * @version 1.0
 */
public class ChatMessage implements Serializable {
    private static final long serialVersionUID = 1L;

    private int chatId;
    private int userId;
    private String sessionId;
    private String messageType; // 'USER' or 'AI'
    private String message;
    private String contextType; // 'GENERAL', 'RECIPE_SUGGESTION', 'COOKING_HELP', 'SUBSTITUTION'
    private int relatedRecipeId;
    private Timestamp createdAt;

    // Constructors
    public ChatMessage() {
    }

    public ChatMessage(int userId, String sessionId, String messageType, String message) {
        this.userId = userId;
        this.sessionId = sessionId;
        this.messageType = messageType;
        this.message = message;
        this.contextType = "GENERAL";
    }

    public ChatMessage(int userId, String sessionId, String messageType, String message,
                      String contextType, int relatedRecipeId) {
        this.userId = userId;
        this.sessionId = sessionId;
        this.messageType = messageType;
        this.message = message;
        this.contextType = contextType;
        this.relatedRecipeId = relatedRecipeId;
    }

    // Getters and Setters
    public int getChatId() { return chatId; }
    public void setChatId(int chatId) { this.chatId = chatId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getSessionId() { return sessionId; }
    public void setSessionId(String sessionId) { this.sessionId = sessionId; }

    public String getMessageType() { return messageType; }
    public void setMessageType(String messageType) { this.messageType = messageType; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public String getContextType() { return contextType; }
    public void setContextType(String contextType) { this.contextType = contextType; }

    public int getRelatedRecipeId() { return relatedRecipeId; }
    public void setRelatedRecipeId(int relatedRecipeId) { this.relatedRecipeId = relatedRecipeId; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public boolean isUserMessage() {
        return "USER".equalsIgnoreCase(messageType);
    }

    public boolean isAIMessage() {
        return "AI".equalsIgnoreCase(messageType);
    }

    @Override
    public String toString() {
        return "ChatMessage{" +
                "chatId=" + chatId +
                ", messageType='" + messageType + '\'' +
                ", contextType='" + contextType + '\'' +
                '}';
    }
}
