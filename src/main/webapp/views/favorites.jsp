<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Favorites | Gustocraft</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

<style>
body { background:#f9fafb; }

.page-title {
    background:#fff;
    padding:28px;
    border-radius:16px;
    box-shadow:0 6px 18px rgba(0,0,0,.06);
    margin-bottom:25px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.recipe-card {
    background:#fff;
    border-radius:16px;
    overflow:hidden;
    box-shadow:0 6px 16px rgba(0,0,0,.06);
    transition:.3s;
}
.recipe-card:hover { transform:translateY(-6px); }

.recipe-img {
    height:180px;
    background:#e5e7eb;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#6b7280;
    font-size: 14px;
    overflow: hidden;
    position: relative;
}

.recipe-img img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.remove-btn {
    position:absolute;
    top:10px;
    right:10px;
    border:none;
    background:rgba(220, 53, 69, 0.9);
    color:#fff;
    border-radius:50%;
    width:38px;
    height:38px;
    z-index: 10;
    cursor: pointer;
    transition: 0.2s;
    display: flex;
    align-items: center;
    justify-content: center;
}
.remove-btn:hover { background: #dc3545; transform: scale(1.1); }

.recipe-body { padding:16px; }
.recipe-title { font-weight:600; font-size: 1.1rem; margin-bottom: 5px; }
.recipe-meta { font-size:13px; color:#6b7280; margin-bottom: 8px; }
.stars { color:#facc15; margin-bottom: 10px; }

.empty-state {
    text-align:center;
    padding:60px 20px;
    color:#6b7280;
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
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/search.jsp">Search</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/recipe/myRecipes">My Recipes</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/views/favorites.jsp">Favorites</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container my-5">

<div class="page-title">
    <div>
        <h3 class="mb-0">❤️ My Favorite Recipes</h3>
        <small class="text-muted">Saved recipes for quick access</small>
    </div>
    <span class="badge bg-danger fs-6"><span id="favCount">0</span> Favorites</span>
</div>

<div class="row mb-3">
    <div class="col-md-4 ms-auto">
        <select class="form-select" id="sortSelect" onchange="applySort()">
            <option value="recent">Recently Added</option>
            <option value="rating">Highest Rating</option>
            <option value="name">Recipe Name (A–Z)</option>
        </select>
    </div>
</div>

<div class="row g-4" id="favoritesContainer"></div>

<div id="emptyState" class="empty-state d-none">
    <i class="bi bi-heart fs-1" style="font-size: 3rem;"></i>
    <h5 class="mt-3">No favorites yet</h5>
    <p>Save recipes to access them quickly.</p>
    <a href="${pageContext.request.contextPath}/views/search.jsp" class="btn btn-primary mt-2">
        Browse Recipes
    </a>
</div>

</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/js/bootstrap.bundle.min.js"></script>

<script>
// Global variables
const contextPath = '${pageContext.request.contextPath}';
let favorites = [];

$(document).ready(function() {
    loadFavorites();
});

function loadFavorites() {
    $.getJSON(contextPath + '/recipe/favorites', function(res) {
        // Handle "Login required" response
        if (res.message === "Login required") {
            window.location.href = contextPath + '/views/login.jsp';
            return;
        }
        
        if (!res || !res.success) {
            console.error("Failed to load favorites");
            return;
        }

        favorites = res.data || [];
        $('#favCount').text(favorites.length);
        renderFavorites(favorites);
    }).fail(function() {
        console.error("Error connecting to server");
    });
}

function renderFavorites(list) {
    if (!list.length) {
        $('#favoritesContainer').html('');
        $('#emptyState').removeClass('d-none');
        return;
    }

    $('#emptyState').addClass('d-none');
    let html = '';

    list.forEach(function(r) {
        // Safe checks for data
        // NOTE: Backend sends 'recipeId' and 'title', not 'id' and 'name'
        const id = r.recipeId; 
        const title = r.title || 'Untitled';
        const prepTime = r.prepTime ? r.prepTime : 'N/A';
        const difficulty = r.difficulty ? r.difficulty : 'Medium';
        const rating = r.rating ? r.rating : 0;
        
        // Image handling
        let imagePart = '<div class="recipe-img"><i class="bi bi-image fs-1"></i></div>';
        if(r.imageUrl && r.imageUrl !== 'default.jpg') {
            imagePart = '<div class="recipe-img"><img src="' + r.imageUrl + '" alt="Recipe"></div>';
        }

        // Using concatenation to avoid JSP conflicts
        html += 
        '<div class="col-md-6 col-lg-4">' +
            '<div class="recipe-card h-100">' +
                '<div class="position-relative">' +
                    imagePart +
                    '<button class="remove-btn shadow" onclick="removeFavorite(' + id + ')" title="Remove">' +
                        '<i class="bi bi-trash"></i>' +
                    '</button>' +
                '</div>' +
                '<div class="recipe-body">' +
                    '<div class="recipe-title text-truncate">' + title + '</div>' +
                    '<div class="recipe-meta">' +
                        '<i class="bi bi-clock"></i> ' + prepTime + ' min &bull; ' + 
                        '<span class="badge bg-light text-dark border">' + difficulty + '</span>' +
                    '</div>' +
                    '<div class="stars">' + renderStars(rating) + '</div>' +
                    '<a href="' + contextPath + '/recipe/view?id=' + id + '"' +
                       'class="btn btn-sm btn-outline-primary mt-2 w-100">' +
                        'View Recipe' +
                    '</a>' +
                '</div>' +
            '</div>' +
        '</div>';
    });

    $('#favoritesContainer').html(html);
}

function renderStars(rating) {
    let stars = '';
    for (let i = 1; i <= 5; i++) {
        stars += i <= rating ? '<i class="bi bi-star-fill"></i> ' : '<i class="bi bi-star"></i> ';
    }
    return stars;
}

function applySort() {
    const type = $('#sortSelect').val();
    let sorted = favorites.slice(); // Copy array

    if (type === 'rating') {
        sorted.sort(function(a,b) { return (b.rating||0) - (a.rating||0); });
    }
    if (type === 'name') {
        sorted.sort(function(a,b) { 
            return (a.title || '').localeCompare(b.title || ''); 
        });
    }
    // 'recent' is default, no sort needed (assuming API returns recent first)

    renderFavorites(sorted);
}

function removeFavorite(id) {
    if (!confirm('Remove this recipe from your favorites?')) return;

    $.post(contextPath + '/recipe/toggleFavorite',
        { recipeId: id },
        function(res){
            if (res && res.success) {
                // Remove from local array
                favorites = favorites.filter(function(f) { return f.recipeId !== id; });
                
                // Update UI count
                $('#favCount').text(favorites.length);
                
                // Re-render
                renderFavorites(favorites);
            } else {
                alert('Could not remove favorite. Please try again.');
            }
        },
        'json'
    );
}
</script>

</body>
</html>