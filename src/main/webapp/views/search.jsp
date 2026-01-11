<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Search Recipes | Gustocraft</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

<style>
body { background:#f9fafb; }

.search-card {
    background:#fff;
    border-radius:18px;
    box-shadow:0 10px 30px rgba(0,0,0,.06);
}

.ingredient-chip {
    display:inline-flex;
    align-items:center;
    gap:6px;
    padding:6px 12px;
    border-radius:20px;
    background:#e8f5e9;
    color:#2e7d32;
    font-size:13px;
    margin:4px;
}
.ingredient-chip i { cursor:pointer; }

.recipe-card {
    background:#fff;
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 6px 16px rgba(0,0,0,.06);
    transition:.3s;
}
.recipe-card:hover { transform:translateY(-6px); }

.recipe-img {
    height:200px;
    background:linear-gradient(135deg,#667eea,#764ba2);
    display:flex;
    align-items:center;
    justify-content:center;
    color:#fff;
    font-size:48px;
    opacity:.7;
    position: relative;
}

.favorite-btn {
    position: absolute;
    top: 10px;
    right: 10px;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: rgba(255,255,255,0.9);
    border: none;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    color: #dc3545;
    transition: all 0.3s;
    z-index: 10;
}

.favorite-btn:hover {
    background: #fff;
    transform: scale(1.1);
}

.favorite-btn.favorited i {
    color: #dc3545;
}

.favorite-btn i {
    color: #dc3545;
}
</style>
</head>

<body>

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
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/views/search.jsp">Search</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/recipe/myRecipes">My Recipes</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/favorites.jsp">Favorites</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container py-5">

<div class="text-center mb-4">
    <h2 class="fw-bold">🍳 Find Recipes From What You Have</h2>
    <p class="text-muted mb-0">
        Select ingredients or search by name — let Gustocraft recommend the best matches.
    </p>
</div>

<div class="row mb-5">
<div class="col-lg-9 mx-auto">
<div class="search-card p-4">

<ul class="nav nav-pills mb-4 justify-content-center">
    <li class="nav-item">
        <button class="nav-link active" data-bs-toggle="pill" data-bs-target="#ingredients">
            🥕 By Ingredients
        </button>
    </li>
    <li class="nav-item">
        <button class="nav-link" data-bs-toggle="pill" data-bs-target="#text">
            🔤 By Name
        </button>
    </li>
</ul>

<div class="tab-content">

<div class="tab-pane fade show active" id="ingredients">
<form id="ingredientSearchForm">

<div class="mb-3">
    <label class="form-label fw-semibold">Ingredients you have</label>
    <div class="input-group input-group-lg">
        <input type="text" id="ingredientInput" class="form-control"
               placeholder="Type ingredient (e.g. tomato, garlic)">
        <button type="button" class="btn btn-success" id="addIngredientBtn">
            Add
        </button>
    </div>
    <div id="ingredientSuggestions" class="list-group mt-2 d-none"></div>
</div>

<div id="ingredientTags" class="mb-3"></div>

<button type="submit" class="btn btn-success btn-lg w-100">
    🤖 Get AI Recipe Recommendations
</button>

</form>
</div>

<div class="tab-pane fade" id="text">
<form action="${pageContext.request.contextPath}/search/byText" method="GET">
    <label class="form-label fw-semibold">Recipe name or keyword</label>
    <input type="text" name="query" class="form-control form-control-lg mb-3"
           placeholder="Pasta, Cake, Vegetarian..." required>
    <button class="btn btn-success btn-lg w-100">
        🔍 Search Recipes
    </button>
</form>
</div>

</div>
</div>
</div>
</div>

<c:if test="${not empty results}">
<div class="row">
<div class="col-lg-11 mx-auto">

<h4 class="mb-4">
    <c:choose>
        <c:when test="${searchType eq 'ingredients'}">
            🎯 Recommendations for: <span class="text-primary">${userIngredients}</span>
        </c:when>
        <c:otherwise>
            Search Results
        </c:otherwise>
    </c:choose>
    <span class="badge bg-secondary">${resultCount}</span>
</h4>

<div class="row g-4">
<c:forEach var="result" items="${results}">
<div class="col-md-6 col-lg-4">

<div class="recipe-card">
<div class="recipe-img">
    <c:choose>
        <c:when test="${not empty result.imageUrl}">
            <img src="${result.imageUrl}" alt="${result.title}" style="width:100%;height:100%;object-fit:cover;">
        </c:when>
        <c:otherwise>
            <i class="bi bi-image"></i>
        </c:otherwise>
    </c:choose>
    
    <button class="favorite-btn" data-recipe-id="${result.recipeId}" onclick="toggleFavorite(${result.recipeId}, this)">
        <i class="bi bi-heart"></i>
    </button>
</div>

<div class="p-3">
<h5 class="mb-2">${result.title}</h5>

<c:if test="${searchType eq 'ingredients' && not empty result.matchPercentage}">
<div class="mb-2">
    <span class="badge bg-success">✓ ${result.matchPercentage}% Match</span>
    <small class="text-muted">(${result.matchedIngredients}/${result.totalIngredients})</small>
</div>
</c:if>

<div class="mb-2">
<span class="badge bg-warning text-dark">⭐ ${result.avgRating}/5</span>
<span class="badge bg-info">${result.difficulty}</span>
<span class="badge bg-light text-dark">⏱ ${result.totalTimeMinutes} min</span>
</div>

<div class="d-grid gap-2">
<a href="${pageContext.request.contextPath}/recipe/view?id=${result.recipeId}"
   class="btn btn-primary btn-sm">View Recipe →</a>

<c:if test="${searchType eq 'ingredients'}">
<button class="btn btn-outline-secondary btn-sm explain-recipe-btn" 
        data-recipe-id="${result.recipeId}" 
        data-ingredients="${userIngredients}" 
        data-match="${result.matchPercentage}">
    <i class="bi bi-robot"></i> Why this?
</button>
<div id="explanation-${result.recipeId}" class="alert alert-info mt-2 d-none" style="font-size:13px;"></div>
</c:if>
</div>

</div>
</div>

</div>
</c:forEach>
</div>
</div>
</div>
</c:if>

<c:if test="${hasResults eq false && searchType eq 'ingredients'}">
<div class="text-center py-5">
    <i class="bi bi-search fs-1 text-muted"></i>
    <h4 class="mt-3">No recipes found</h4>
    <p class="text-muted">
        No matches for: <strong>${userIngredients}</strong><br>
        Let AI generate a custom recipe!
    </p>
    <button class="btn btn-primary btn-lg" id="generateRecipeBtn" data-ingredients="${userIngredients}">
        <i class="bi bi-stars"></i> Generate with AI
    </button>
    <div id="ai-recipe-container" class="mt-4 d-none">
        <div class="card mx-auto" style="max-width:700px;">
            <div class="card-header bg-primary text-white">
                <i class="bi bi-robot"></i> AI-Generated Recipe
            </div>
            <div class="card-body" id="ai-recipe-content" style="white-space:pre-wrap;text-align:left;"></div>
        </div>
    </div>
</div>
</c:if>

<c:if test="${empty recipes && not empty param.query}">
<div class="text-center py-5">
    <i class="bi bi-search fs-1 text-muted"></i>
    <h5 class="mt-3">No recipes found</h5>
    <p class="text-muted">Try adding more ingredients or ask the AI assistant.</p>
    <a href="${pageContext.request.contextPath}/views/chatbot.jsp"
       class="btn btn-outline-primary">
       🤖 Ask AI Assistant
    </a>
</div>
</c:if>

</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
let selectedIngredients = [];

// 1. INPUT HANDLER
$('#ingredientInput').on('input', function() {
    const q = $(this).val();
    if (q.length < 2) return $('#ingredientSuggestions').addClass('d-none');

    $.getJSON('${pageContext.request.contextPath}/search/suggest?q=' + q, function(data){
        const box = $('#ingredientSuggestions').empty();
        data.forEach(function(i) {
            // Escape any single quotes in name to prevent JS errors
            var safeName = i.name.replace(/'/g, "\\'");
            
            // Using standard string concatenation
            box.append(
                "<div class='list-group-item' onclick=\"addIngredient(" + i.ingredientId + ", '" + safeName + "')\">" +
                "🥕 " + i.name +
                "</div>"
            );
        });
        box.removeClass('d-none');
    });
});

function addIngredient(id, name){
    // Avoid duplicates
    if(selectedIngredients.find(function(i){ return i.id === id; })) return;
    
    selectedIngredients.push({id: id, name: name});
    renderIngredients();
    $('#ingredientInput').val('').focus();
    $('#ingredientSuggestions').addClass('d-none');
}

function removeIngredient(id){
    selectedIngredients = selectedIngredients.filter(function(i){ return i.id !== id; });
    renderIngredients();
}

// 2. RENDER TAGS
function renderIngredients(){
    const box = $('#ingredientTags').empty();
    selectedIngredients.forEach(function(i){
        // Using standard string concatenation
        box.append(
            '<span class="ingredient-chip">' +
            i.name +
            '<i class="bi bi-x" onclick="removeIngredient(' + i.id + ')"></i>' +
            '</span>'
        );
    });
}

// 3. SUBMIT FORM
$('#ingredientSearchForm').submit(function(e){
    e.preventDefault();
    if(!selectedIngredients.length) {
        const text = $('#ingredientInput').val().trim();
        if(!text) return alert('Enter ingredients');
        window.location.href = '${pageContext.request.contextPath}/search/byIngredients?ingredients=' + encodeURIComponent(text);
    } else {
        // Extract names and join them
        const names = selectedIngredients.map(function(i){ return i.name; }).join(',');
        window.location.href = '${pageContext.request.contextPath}/search/byIngredients?ingredients=' + encodeURIComponent(names);
    }
});

/**
 * AI ENHANCEMENT: Explain recommendation
 */
$(document).on('click', '.explain-recipe-btn', function() {
    const btn = $(this);
    const recipeId = btn.data('recipe-id');
    const ingredients = btn.data('ingredients');
    const matchPercentage = btn.data('match');
    const container = $('#explanation-' + recipeId);
    
    container.removeClass('d-none').html('<i class="spinner-border spinner-border-sm"></i> Generating...');
    
    $.ajax({
        url: '${pageContext.request.contextPath}/search/explainRecipe',
        data: { recipeId: recipeId, ingredients: ingredients, matchPercentage: matchPercentage },
        success: function(r) {
            if(r.success) {
                container.html('<strong>🤖 AI:</strong><br>' + r.explanation);
            } else {
                container.html('<span class="text-danger">Failed</span>');
            }
        },
        error: function() { container.html('<span class="text-danger">Error</span>'); }
    });
});

/**
 * AI FALLBACK: Generate recipe
 */
$('#generateRecipeBtn').on('click', function() {
    const ingredients = $(this).data('ingredients');
    $('#ai-recipe-container').removeClass('d-none');
    $('#ai-recipe-content').html('<div class="text-center"><i class="spinner-border"></i><br>Generating...</div>');
    
    $.ajax({
        url: '${pageContext.request.contextPath}/search/generateRecipe',
        data: { ingredients: ingredients },
        success: function(r) {
            $('#ai-recipe-content').html(r.success ? r.recipe : '<span class="text-danger">Failed: ' + r.message + '</span>');
        },
        error: function() { $('#ai-recipe-content').html('<span class="text-danger">Error</span>'); }
    });
});

/**
 * FAVORITE: Toggle favorite status
 */
function toggleFavorite(recipeId, btn) {
    // Prevent the button click from opening the recipe card (bubbling)
    if(event) event.stopPropagation();
    
    fetch('${pageContext.request.contextPath}/recipe/toggleFavorite', {
        method: 'POST',
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: 'recipeId=' + recipeId
    })
    .then(response => response.json())
    .then(data => {
        if (data.message === "Login required") {
            // Redirect to login if session is invalid
            if(confirm("You need to login to save favorites. Go to login page?")) {
                window.location.href = '${pageContext.request.contextPath}/views/login.jsp';
            }
            return;
        }

        if (data.success) {
            // Update the heart icon visually
            const icon = btn.querySelector('i');
            if (data.isFavorite) {
                btn.classList.remove('btn-light', 'text-muted');
                btn.classList.add('btn-danger', 'text-white');
                icon.classList.remove('bi-heart');
                icon.classList.add('bi-heart-fill');
            } else {
                btn.classList.remove('btn-danger', 'text-white');
                btn.classList.add('btn-light', 'text-muted');
                icon.classList.remove('bi-heart-fill');
                icon.classList.add('bi-heart');
            }
        } else {
            alert('Could not save favorite.');
        }
    })
    .catch(error => console.error('Error:', error));
}
</script>

</body>
</html>