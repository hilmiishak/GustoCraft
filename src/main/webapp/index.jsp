<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gustocraft - Recipe Recommendation System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        .hero-section {
            background: linear-gradient(135deg, #FF6B6B 0%, #FF8E53 100%);
            padding: 80px 0;
        }
        .feature-icon {
            font-size: 2.5rem;
            color: #FF6B6B;
            margin-bottom: 1rem;
        }
        .recipe-card {
            transition: transform 0.2s;
            border: none;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .recipe-card:hover {
            transform: translateY(-5px);
        }
        .card-img-top {
            height: 200px;
            object-fit: cover;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">
                🔥 Gustocraft
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    
                    <c:choose>
                        <%-- IF USER IS LOGGED IN: Show Full Menu --%>
                        <c:when test="${not empty sessionScope.user}">
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/dashboard.jsp">Dashboard</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/search.jsp">Search</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/recipe/myRecipes">My Recipes</a></li>
                            <li class="nav-item"><a class="nav-link btn btn-outline-light ms-2" href="${pageContext.request.contextPath}/auth/logout">Logout</a></li>
                        </c:when>
                        
                        <%-- IF GUEST: Show ONLY Login & Register --%>
                        <c:otherwise>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/login.jsp">Login</a></li>
                            <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/register.jsp">Register</a></li>
                        </c:otherwise>
                    </c:choose>

                </ul>
            </div>
        </div>
    </nav>

    <section class="hero-section text-white text-center">
        <div class="container">
            <h1 class="display-4 fw-bold mb-3">Cook Smarter, Not Harder</h1>
            <p class="lead mb-4">Discover AI-powered recipes based on ingredients you already have.</p>
            
            <div class="d-flex justify-content-center gap-3">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <a href="${pageContext.request.contextPath}/views/search.jsp" class="btn btn-light btn-lg px-4 text-danger fw-bold">Find Recipes</a>
                        <a href="${pageContext.request.contextPath}/views/chatbot.jsp" class="btn btn-outline-light btn-lg px-4">Ask AI Chef</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/views/login.jsp" class="btn btn-light btn-lg px-4 text-danger fw-bold">Get Started</a>
                        <a href="${pageContext.request.contextPath}/views/register.jsp" class="btn btn-outline-light btn-lg px-4">Join Now</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <h2 class="text-center mb-5 fw-bold">🔥 Trending Now</h2>
            <div class="row g-4">
                <c:forEach var="r" items="${featuredRecipes}">
                    <div class="col-md-4">
                        <div class="card recipe-card h-100">
                            <img src="${r.imageUrl}" class="card-img-top" 
                                 onerror="this.src='https://placehold.co/600x400?text=No+Image'" 
                                 alt="${r.title}">
                            
                            <div class="card-body">
                                <h5 class="card-title text-truncate">${r.title}</h5>
                                <p class="card-text text-muted small text-truncate">${r.description}</p>
                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <span class="badge bg-warning text-dark">⭐ ${r.avgRating}</span>
                                    <small class="text-muted">⏱ ${r.prepTimeMinutes + r.cookTimeMinutes} min</small>
                                </div>
                            </div>
                            <div class="card-footer bg-white border-top-0 pb-3">
                                <a href="${pageContext.request.contextPath}/recipe/view?id=${r.recipeId}" class="btn btn-outline-danger w-100">View Recipe</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>

                <c:if test="${empty featuredRecipes}">
                    <div class="col-12 text-center text-muted">
                        <p>No featured recipes found yet.</p>
                    </div>
                </c:if>
            </div>
        </div>
    </section>

    <section class="py-5 bg-light">
        <div class="container">
            <div class="row text-center g-4">
                <div class="col-md-4">
                    <i class="bi bi-search feature-icon"></i>
                    <h4>Smart Search</h4>
                    <p class="text-muted">Input your ingredients, and we'll tell you exactly what you can cook right now.</p>
                </div>
                <div class="col-md-4">
                    <i class="bi bi-robot feature-icon"></i>
                    <h4>AI Chef</h4>
                    <p class="text-muted">Chat with our intelligent bot for personalized cooking tips and substitutions.</p>
                </div>
                <div class="col-md-4">
                    <i class="bi bi-people feature-icon"></i>
                    <h4>Community</h4>
                    <p class="text-muted">Share your own creations, write reviews, and build your own cookbook.</p>
                </div>
            </div>
        </div>
    </section>

    <footer class="bg-dark text-white py-4 mt-auto">
        <div class="container text-center">
            <p class="mb-0">&copy; 2026 Gustocraft. All rights reserved.</p>
            <small class="text-white-50">Cooked with code & love.</small>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>