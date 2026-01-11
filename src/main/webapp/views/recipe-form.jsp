<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>${empty recipe ? 'Create' : 'Edit'} Recipe | Gustocraft</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow border-0">
                    <div class="card-body p-4">
                        <h3 class="mb-4">${empty recipe ? '🍳 Share a New Recipe' : '✏️ Edit Recipe'}</h3>
                        
                        <%-- Determine if we are Saving or Updating --%>
                        <c:choose>
                            <c:when test="${empty recipe}">
                                <c:set var="formAction" value="${pageContext.request.contextPath}/recipe/save" />
                            </c:when>
                            <c:otherwise>
                                <c:set var="formAction" value="${pageContext.request.contextPath}/recipe/update" />
                            </c:otherwise>
                        </c:choose>

                        <form action="${formAction}" method="POST">
                            <%-- If editing, we need the ID --%>
                            <c:if test="${not empty recipe}">
                                <input type="hidden" name="recipeId" value="${recipe.recipeId}">
                            </c:if>
                            
                            <div class="mb-3">
                                <label class="form-label">Recipe Title</label>
                                <input type="text" name="title" class="form-control form-control-lg" 
                                       value="${recipe.title}" placeholder="e.g. Grandma's Apple Pie" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Image URL</label>
                                <input type="url" name="imageUrl" class="form-control" 
                                       value="${recipe.imageUrl}" placeholder="https://example.com/food.jpg">
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label class="form-label">Description</label>
                                    <textarea name="description" class="form-control" rows="3" required>${recipe.description}</textarea>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label">Details</label>
                                    <div class="row g-2">
                                        <div class="col-6"><input type="number" name="prepTime" class="form-control" value="${recipe.prepTimeMinutes}" placeholder="Prep Min" required></div>
                                        <div class="col-6"><input type="number" name="cookTime" class="form-control" value="${recipe.cookTimeMinutes}" placeholder="Cook Min" required></div>
                                        <div class="col-6"><input type="number" name="servings" class="form-control" value="${recipe.servings}" placeholder="Servings" required></div>
                                        <div class="col-6">
                                            <select name="difficulty" class="form-select">
                                                <option ${recipe.difficulty == 'Easy' ? 'selected' : ''}>Easy</option>
                                                <option ${recipe.difficulty == 'Medium' ? 'selected' : ''}>Medium</option>
                                                <option ${recipe.difficulty == 'Hard' ? 'selected' : ''}>Hard</option>
                                            </select>
                                        </div>
                                    </div>
                                    <input type="text" name="cuisine" class="form-control mt-2" value="${recipe.cuisine}" placeholder="Cuisine (e.g. Italian)" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Instructions</label>
                                <textarea name="instructions" class="form-control" rows="8" required>${recipe.instructions}</textarea>
                            </div>

                            <div class="d-flex justify-content-between">
                                <a href="${pageContext.request.contextPath}/recipe/myRecipes" class="btn btn-light">Cancel</a>
                                <button type="submit" class="btn btn-primary px-4">
                                    ${empty recipe ? 'Publish Recipe' : 'Save Changes'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>