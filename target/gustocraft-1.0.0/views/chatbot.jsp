<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chatbot - Gustocraft AI Assistant</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.0/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        .chat-container {
            display: flex;
            flex-direction: column;
            height: calc(100vh - 100px);
        }
        .chat-messages {
            flex: 1;
            overflow-y: auto;
            padding: 20px;
            background: #f8f9fa;
        }
        .chat-message {
            display: flex;
            margin-bottom: 15px;
            animation: slideIn 0.3s ease;
        }
        @keyframes slideIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .message-user {
            justify-content: flex-end;
        }
        .message-ai {
            justify-content: flex-start;
        }
        .message-bubble {
            max-width: 60%;
            padding: 12px 16px;
            border-radius: 15px;
            word-wrap: break-word;
            line-height: 1.4;
        }
        .bubble-user {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .bubble-ai {
            background: white;
            color: #333;
            border: 1px solid #e0e0e0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .typing-indicator {
            display: flex;
            gap: 4px;
            padding: 12px 16px;
            background: white;
            border-radius: 15px;
            width: fit-content;
            border: 1px solid #e0e0e0;
        }
        .typing-dot {
            width: 8px;
            height: 8px;
            background: #999;
            border-radius: 50%;
            animation: typing 1.4s infinite;
        }
        .typing-dot:nth-child(2) { animation-delay: 0.2s; }
        .typing-dot:nth-child(3) { animation-delay: 0.4s; }
        @keyframes typing {
            0%, 60%, 100% { opacity: 0.3; transform: translateY(0); }
            30% { opacity: 1; transform: translateY(-10px); }
        }
        .chat-input-area {
            padding: 20px;
            background: white;
            border-top: 1px solid #e0e0e0;
        }
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 10px;
            margin-bottom: 15px;
        }
        .quick-action-btn {
            padding: 8px 12px;
            font-size: 12px;
            border-radius: 6px;
            border: 1px solid #e0e0e0;
            background: white;
            cursor: pointer;
            transition: all 0.2s;
        }
        .quick-action-btn:hover {
            background: #f0f0f0;
            border-color: #667eea;
        }
        .input-group {
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/views/dashboard.jsp">
                🔥 Gustocraft
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/search.jsp">Search</a></li>
                    <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/recipe/myRecipes">My Recipes</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/favorites.jsp">Favorites</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="chat-container">
        <!-- Messages -->
        <div class="chat-messages" id="chatMessages">
            <div class="chat-message message-ai">
                <div class="message-bubble bubble-ai">
                    <strong>🤖 Gustocraft Assistant</strong><br>
                    Hello! I'm your AI cooking assistant. I can help you:
                    <ul class="mt-2 mb-0" style="font-size: 14px;">
                        <li>Suggest recipes based on ingredients</li>
                        <li>Provide cooking guidance and tips</li>
                        <li>Find ingredient substitutes</li>
                        <li>Plan meals for you</li>
                    </ul>
                </div>
            </div>
        </div>

        <!-- Input Area -->
        <div class="chat-input-area">
            <div class="quick-actions">
                <button class="quick-action-btn" onclick="sendQuickMessage('I have tomato, garlic, and pasta')">
                    <i class="bi bi-lightning"></i> Recipe from tomato, garlic, pasta
                </button>
                <button class="quick-action-btn" onclick="sendQuickMessage('How do I make homemade pasta?')">
                    <i class="bi bi-question-circle"></i> How to make pasta?
                </button>
                <button class="quick-action-btn" onclick="sendQuickMessage('I need a dairy-free substitute for butter')">
                    <i class="bi bi-swap"></i> Butter substitute (dairy-free)
                </button>
                <button class="quick-action-btn" onclick="sendQuickMessage('Plan a vegetarian meal for 3 days')">
                    <i class="bi bi-calendar"></i> 3-day meal plan
                </button>
            </div>

            <form id="chatForm" onsubmit="sendMessage(event)">
                <div class="input-group">
                    <input type="text" class="form-control form-control-lg" id="messageInput" 
                           placeholder="Ask me anything about cooking..."
                           autocomplete="off">
                    <button class="btn btn-primary" type="submit" id="sendBtn">
                        <i class="bi bi-send"></i> Send
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        function scrollToBottom() {
            const chatMessages = document.getElementById('chatMessages');
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        function addUserMessage(text) {
            const html = `
                <div class="chat-message message-user">
                    <div class="message-bubble bubble-user">
                        \${escapeHtml(text)}
                    </div>
                </div>
            `;
            document.getElementById('chatMessages').insertAdjacentHTML('beforeend', html);
            scrollToBottom();
        }

        function addAIMessage(text) {
            const html = `
                <div class="chat-message message-ai">
                    <div class="message-bubble bubble-ai">
                        \${text}
                    </div>
                </div>
            `;
            document.getElementById('chatMessages').insertAdjacentHTML('beforeend', html);
            scrollToBottom();
        }

        function showTyping() {
            const html = `
                <div class="chat-message message-ai" id="typingIndicator">
                    <div class="typing-indicator">
                        <div class="typing-dot"></div>
                        <div class="typing-dot"></div>
                        <div class="typing-dot"></div>
                    </div>
                </div>
            `;
            document.getElementById('chatMessages').insertAdjacentHTML('beforeend', html);
            scrollToBottom();
        }

        function removeTyping() {
            const typingIndicator = document.getElementById('typingIndicator');
            if (typingIndicator) typingIndicator.remove();
        }

        function escapeHtml(text) {
            const map = {
                '&': '&amp;',
                '<': '&lt;',
                '>': '&gt;',
                '"': '&quot;',
                "'": '&#039;'
            };
            return text.replace(/[&<>"']/g, m => map[m]);
        }

        function sendMessage(e) {
            e.preventDefault();
            const input = document.getElementById('messageInput');
            const message = input.value.trim();

            if (!message) return;

            addUserMessage(message);
            input.value = '';
            document.getElementById('sendBtn').disabled = true;
            showTyping();

            $.ajax({
                url: '${pageContext.request.contextPath}/chatbot/chat',
                type: 'POST',
                data: { message: message },
                dataType: 'json',
                success: function(response) {
                    removeTyping();
                    if (response.success) {
                        addAIMessage(response.message.replace(/\n/g, '<br>'));
                    } else {
                        addAIMessage('Sorry, I encountered an error. Please try again.');
                    }
                },
                error: function() {
                    removeTyping();
                    addAIMessage('Sorry, I\'m having trouble connecting. Please try again later.');
                },
                complete: function() {
                    document.getElementById('sendBtn').disabled = false;
                    document.getElementById('messageInput').focus();
                }
            });
        }

        function sendQuickMessage(message) {
            document.getElementById('messageInput').value = message;
            document.getElementById('chatForm').dispatchEvent(new Event('submit'));
        }

        document.getElementById('messageInput').focus();
    </script>
</body>
</html>
