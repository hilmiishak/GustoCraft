# 📐 Gustocraft System Architecture

## 1. Overview

Gustocraft is a web-based recipe recommendation system built using the **Model-View-Controller (MVC)** architecture pattern with Java Servlets, JSP, and MySQL.

---

## 2. MVC Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                              CLIENT LAYER                                    │
│  ┌─────────────────────────────────────────────────────────────────────┐    │
│  │                        Web Browser                                   │    │
│  │  (User interactions, form submissions, AJAX requests)               │    │
│  └─────────────────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                              VIEW LAYER (JSP)                                │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐          │
│  │login.jsp │ │dashboard │ │search.jsp│ │recipe.jsp│ │chatbot   │          │
│  │          │ │.jsp      │ │          │ │          │ │.jsp      │          │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘          │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐          │
│  │register  │ │favorites │ │profile   │ │admin     │ │error.jsp │          │
│  │.jsp      │ │.jsp      │ │.jsp      │ │.jsp      │ │          │          │
│  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘          │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                          CONTROLLER LAYER (Servlets)                         │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐       │
│  │ AuthServlet  │ │RecipeServlet │ │SearchServlet │ │ChatbotServlet│       │
│  │ - login      │ │ - CRUD ops   │ │ - ingredient │ │ - AI chat    │       │
│  │ - logout     │ │ - view       │ │   search     │ │ - suggestions│       │
│  │ - register   │ │ - rate       │ │ - recommend  │ │ - substitutes│       │
│  └──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘       │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐                        │
│  │FavoriteServlet│ │ UserServlet │ │ AdminServlet │                        │
│  │ - add/remove │ │ - profile   │ │ - manage     │                        │
│  │ - list       │ │ - update    │ │ - reports    │                        │
│  └──────────────┘ └──────────────┘ └──────────────┘                        │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                           SERVICE LAYER                                      │
│  ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐            │
│  │ RecipeService    │ │ UserService      │ │ GeminiAIService  │            │
│  │ - business logic │ │ - authentication │ │ - API calls      │            │
│  │ - recommendation │ │ - authorization  │ │ - prompt building│            │
│  │   algorithm      │ │ - validation     │ │ - response parse │            │
│  └──────────────────┘ └──────────────────┘ └──────────────────┘            │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                           MODEL LAYER (DAO + POJO)                          │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                        Data Access Objects (DAO)                     │   │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │   │
│  │  │UserDAO   │ │RecipeDAO │ │IngredientDAO│ │FavoriteDAO│ │ReviewDAO│  │   │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘  │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                      Plain Old Java Objects (POJO)                   │   │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │   │
│  │  │User.java │ │Recipe.java│ │Ingredient│ │Favorite  │ │Review    │  │   │
│  │  │          │ │          │ │.java     │ │.java     │ │.java     │  │   │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘ └──────────┘  │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                          DATABASE LAYER (MySQL)                              │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │                      gustocraft_db                                   │   │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────────┐ ┌──────────┐           │   │
│  │  │users     │ │recipes   │ │recipe_       │ │ingredients│           │   │
│  │  │          │ │          │ │ingredients   │ │          │           │   │
│  │  └──────────┘ └──────────┘ └──────────────┘ └──────────┘           │   │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐               │   │
│  │  │favorites │ │reviews   │ │categories│ │sessions  │               │   │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘               │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘

                    EXTERNAL API INTEGRATION
┌─────────────────────────────────────────────────────────────────────────────┐
│                          GOOGLE GEMINI AI API                                │
│  ┌─────────────────────────────────────────────────────────────────────┐   │
│  │  • Recipe Suggestions based on ingredients                          │   │
│  │  • Cooking Guidance and Tips                                        │   │
│  │  • Ingredient Substitution Recommendations                          │   │
│  │  • Interactive Chatbot Conversations                                │   │
│  └─────────────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## 3. Request Flow Diagrams

### 3.1 Standard Request Flow (JSP → Servlet → DAO → DB)

```
┌──────────┐    HTTP Request     ┌──────────────┐    Method Call    ┌──────────┐
│  Browser │ ──────────────────► │   Servlet    │ ────────────────► │   DAO    │
│ (Client) │                     │ (Controller) │                   │ (Model)  │
└──────────┘                     └──────────────┘                   └──────────┘
     ▲                                  │                                │
     │                                  │                                │
     │                                  ▼                                ▼
     │                           ┌──────────────┐              ┌──────────────┐
     │      HTTP Response        │     JSP      │              │    MySQL     │
     │◄──────────────────────────│   (View)     │              │   Database   │
     │                           └──────────────┘              └──────────────┘
     │                                  ▲                                │
     │                                  │                                │
     │                           Forward with                      ResultSet
     │                           Request Attrs                           │
     │                                  │                                │
     │                           ┌──────────────┐                        │
     └───────────────────────────│   Servlet    │◄───────────────────────┘
                                 │   forward()  │
                                 └──────────────┘
```

**Detailed Flow:**
1. User submits form or clicks link in browser
2. HTTP request sent to mapped Servlet
3. Servlet processes request, validates input
4. Servlet calls appropriate DAO method
5. DAO executes SQL query via JDBC
6. MySQL returns ResultSet
7. DAO converts ResultSet to Java objects
8. Servlet sets objects as request attributes
9. Servlet forwards to JSP view
10. JSP renders HTML using JSTL/EL
11. HTML response sent to browser

### 3.2 AI Integration Flow (Servlet → Gemini API → Response)

```
┌──────────┐                     ┌──────────────┐                  ┌─────────────┐
│  Browser │   AJAX/Form POST    │  Chatbot     │   HTTP POST      │  Gemini AI  │
│          │ ──────────────────► │  Servlet     │ ───────────────► │    API      │
└──────────┘                     └──────────────┘                  └─────────────┘
     ▲                                  │                                │
     │                                  │                                │
     │                                  ▼                                │
     │                           ┌──────────────┐                        │
     │                           │ GeminiAI     │                        │
     │                           │ Service      │                        │
     │                           │              │                        │
     │                           │ - Build      │                        │
     │                           │   Prompt     │                        │
     │                           │ - Parse      │◄───────────────────────┘
     │                           │   Response   │       JSON Response
     │                           └──────────────┘
     │                                  │
     │         JSON Response            │
     └──────────────────────────────────┘
```

**Gemini API Integration Steps:**
1. User types message in chatbot interface
2. AJAX request sent to ChatbotServlet
3. Servlet validates and sanitizes input
4. GeminiAIService builds appropriate prompt
5. HTTP POST request to Gemini API endpoint
6. Gemini returns JSON response
7. Service parses and extracts response text
8. Servlet returns JSON to browser
9. JavaScript updates chat interface

---

## 4. Component Responsibilities

### 4.1 View Layer (JSP)
- Display data using JSTL and Expression Language
- Handle user interface rendering
- Form submission and validation feedback
- No business logic (presentation only)

### 4.2 Controller Layer (Servlets)
- Handle HTTP requests (GET, POST, PUT, DELETE)
- Input validation and sanitization
- Session management
- Request routing and forwarding
- Exception handling

### 4.3 Service Layer
- Business logic implementation
- Transaction management
- External API integration (Gemini AI)
- Cross-cutting concerns

### 4.4 Model Layer (DAO)
- Database CRUD operations
- SQL query execution
- Result mapping to POJOs
- Connection management

---

## 5. Security Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                      SECURITY LAYERS                             │
├─────────────────────────────────────────────────────────────────┤
│  1. Authentication Filter                                        │
│     - Check session validity                                     │
│     - Redirect unauthorized users                                │
├─────────────────────────────────────────────────────────────────┤
│  2. Authorization Check                                          │
│     - Role-based access control (USER, ADMIN)                   │
│     - Resource-level permissions                                 │
├─────────────────────────────────────────────────────────────────┤
│  3. Input Validation                                             │
│     - Server-side validation                                     │
│     - SQL injection prevention (PreparedStatement)              │
│     - XSS prevention (output encoding)                          │
├─────────────────────────────────────────────────────────────────┤
│  4. Password Security                                            │
│     - BCrypt hashing (with salt)                                │
│     - No plain text storage                                      │
├─────────────────────────────────────────────────────────────────┤
│  5. Session Management                                           │
│     - Secure session tokens                                      │
│     - Session timeout (30 minutes)                              │
│     - Session invalidation on logout                            │
└─────────────────────────────────────────────────────────────────┘
```

---

## 6. Deployment Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     Apache Tomcat Server                         │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                    gustocraft.war                          │  │
│  │  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐       │  │
│  │  │   WEB-INF   │  │   assets    │  │    views    │       │  │
│  │  │  /classes   │  │  /css, /js  │  │   /*.jsp    │       │  │
│  │  │  /lib       │  │  /images    │  │             │       │  │
│  │  └─────────────┘  └─────────────┘  └─────────────┘       │  │
│  └───────────────────────────────────────────────────────────┘  │
│                              │                                   │
│                              ▼                                   │
│  ┌───────────────────────────────────────────────────────────┐  │
│  │                   Connection Pool                          │  │
│  │                  (HikariCP / DBCP)                        │  │
│  └───────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────────┐
│                      MySQL Server                                │
│                    gustocraft_db                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## 7. Technology Stack Summary

| Layer | Technology | Purpose |
|-------|------------|---------|
| Frontend | JSP, JSTL, HTML5, CSS3, Bootstrap 5 | User Interface |
| Client Scripts | JavaScript, jQuery, AJAX | Dynamic interactions |
| Controller | Java Servlets (Jakarta EE) | Request handling |
| Service | Java Classes | Business logic |
| Data Access | JDBC, DAO Pattern | Database operations |
| Database | MySQL 8.0 | Data persistence |
| Server | Apache Tomcat 10 | Application server |
| AI | Google Gemini API | Intelligent features |
| Security | BCrypt, Filters | Authentication/Authorization |
| Build | Maven | Dependency management |
