<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Recipes | Gustocraft</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/views/dashboard.jsp">🔥 Gustocraft</a>
            <div class="ms-auto">
                <a href="${pageContext.request.contextPath}/views/dashboard.jsp" class="btn btn-outline-light btn-sm">Back to Dashboard</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>My Cookbook 👨‍🍳</h2>
            <a href="${pageContext.request.contextPath}/recipe/create" class="btn btn-primary">
                <i class="bi bi-plus-lg"></i> Create New Recipe
            </a>
        </div>

        <div class="row g-4">
            <c:forEach var="r" items="${myRecipes}">
                <div class="col-md-4">
                    <div class="card h-100 shadow-sm border-0">
                        <img src="${r.imageUrl}" class="card-img-top" style="height: 200px; object-fit: cover;">
                        <div class="card-body">
                            <h5 class="card-title">${r.title}</h5>
                            <p class="text-muted small">${r.description}</p>
                            <div class="d-flex justify-content-between">
                                <span class="badge bg-light text-dark border">⭐ ${r.avgRating}</span>
                                <span class="badge bg-light text-dark border">${r.difficulty}</span>
                            </div>
                        </div>
                <div class="card-footer bg-white border-top-0 d-flex gap-2">
                <a href="${pageContext.request.contextPath}/recipe/view?id=${r.recipeId}" 
                class="btn btn-sm btn-outline-primary flex-grow-1">View</a>
    
                <a href="${pageContext.request.contextPath}/recipe/edit?id=${r.recipeId}" 
                    class="btn btn-sm btn-outline-warning">
                    <i class="bi bi-pencil"></i>
                </a>

                <a href="${pageContext.request.contextPath}/recipe/delete?id=${r.recipeId}" 
                    class="btn btn-sm btn-outline-danger"
                    onclick="return confirm('Are you sure you want to delete this recipe?')">
                    <i class="bi bi-trash"></i>
                </a>
                    </div>
                    </div>
                </div>
            </c:forEach>
            
            <c:if test="${empty myRecipes}">
                <div class="col-12 text-center py-5">
                    <h3 class="text-muted">No recipes yet</h3>
                    <p>Share your culinary secrets with the world!</p>
                    <a href="${pageContext.request.contextPath}/recipe/create" class="btn btn-lg btn-outline-primary mt-3">Create Your First Recipe</a>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>