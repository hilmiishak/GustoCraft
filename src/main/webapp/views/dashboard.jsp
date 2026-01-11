<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard | Gustocraft</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.1/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        body { background: #f9fafb; font-family: 'Segoe UI', system-ui, sans-serif; }
        .welcome-box { background: #ffffff; border-radius: 16px; padding: 30px; box-shadow: 0 6px 18px rgba(0,0,0,.06); margin-bottom: 30px; }
        .ai-tip { background: #fff7ed; border-left: 5px solid #fb923c; padding: 14px; border-radius: 10px; margin-top: 15px; font-size: 14px; }
        
        .quick-card {
            background: #ffffff; border-radius: 16px; padding: 24px; text-align: center;
            box-shadow: 0 6px 16px rgba(0,0,0,.06); transition: .3s; height: 100%;
            border: 1px solid transparent;
        }
        .quick-card:hover { transform: translateY(-6px); box-shadow: 0 14px 30px rgba(0,0,0,.12); border-color: #eee; }
        .quick-card i { font-size: 2.2rem; margin-bottom: 10px; display: block; }

        .section-title { font-weight: 700; margin: 40px 0 20px; color: #111827; }
        .recipe-card { background: #ffffff; border-radius: 16px; overflow: hidden; box-shadow: 0 6px 16px rgba(0,0,0,.06); transition: .3s; }
        .recipe-card:hover { transform: translateY(-5px); }
        .recipe-img { height: 160px; background: #e5e7eb; display: flex; align-items: center; justify-content: center; overflow: hidden; }
        .recipe-body { padding: 15px; }
        .recipe-title { font-weight: 600; margin-bottom: 6px; }
        .stat-box { background: #ffffff; border-radius: 14px; padding: 16px; text-align: center; box-shadow: 0 6px 14px rgba(0,0,0,.05); }
    </style>
</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/views/dashboard.jsp">🔥 Gustocraft</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/views/dashboard.jsp">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/search.jsp">Search</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/recipe/myRecipes">My Recipes</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/favorites.jsp">Favorites</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">Logout</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container my-5">

    <div class="welcome-box">
        <h3>👋 Welcome back, <span id="username">Chef</span></h3>
        <p class="text-muted mb-2">What would you like to cook today?</p>
        <div class="ai-tip">
            🤖 <strong>AI Chef Tip:</strong> Use at least 3 ingredients to get better recommendations!
        </div>
    </div>

    <div class="row g-3">
        <div class="col-6 col-md-3">
            <a href="${pageContext.request.contextPath}/views/search.jsp" class="text-decoration-none text-dark">
                <div class="quick-card">
                    <i class="bi bi-search text-primary"></i>
                    <h6>Find Recipes</h6>
                </div>
            </a>
        </div>

        <div class="col-6 col-md-3">
            <a href="${pageContext.request.contextPath}/views/chatbot.jsp" class="text-decoration-none text-dark">
                <div class="quick-card">
                    <i class="bi bi-robot text-warning"></i>
                    <h6>Ask AI Chef</h6>
                </div>
            </a>
        </div>

        <div class="col-6 col-md-3">
            <a href="${pageContext.request.contextPath}/views/favorites.jsp" class="text-decoration-none text-dark">
                <div class="quick-card">
                    <i class="bi bi-heart-fill text-danger"></i>
                    <h6>Favorites</h6>
                </div>
            </a>
        </div>

        <div class="col-6 col-md-3">
            <a href="${pageContext.request.contextPath}/recipe/myRecipes" class="text-decoration-none text-dark">
                <div class="quick-card" style="border-bottom: 4px solid #198754;">
                    <i class="bi bi-journal-richtext text-success"></i>
                    <h6>My Cookbook</h6>
                </div>
            </a>
        </div>
    </div>

    <h5 class="section-title">Recommended for You</h5>
    <div class="row" id="recommendedContainer"></div>

    <h5 class="section-title">Recently Added</h5>
    <div class="row" id="recentContainer"></div>

    <div class="row mt-4">
        <div class="col-md-3 col-6 mb-3">
            <div class="stat-box"><small>Favorites</small><h4 id="favCount">0</h4></div>
        </div>
        <div class="col-md-3 col-6 mb-3">
            <div class="stat-box"><small>Viewed</small><h4 id="viewCount">0</h4></div>
        </div>
        <div class="col-md-3 col-6 mb-3">
            <div class="stat-box"><small>Reviews</small><h4 id="reviewCount">0</h4></div>
        </div>
        <div class="col-md-3 col-6 mb-3">
            <div class="stat-box"><small>Recipes</small><h4 id="recipeCount">0</h4></div>
        </div>
    </div>

</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
const contextPath = '${pageContext.request.contextPath}';

$(document).ready(function () {
    loadDashboard();
});

function loadDashboard() {
    $.getJSON(contextPath + '/recipe/dashboard', function (res) {
        if (!res || !res.success) {
            if(res && res.message === 'Login required') {
                window.location.href = contextPath + '/views/login.jsp';
            }
            return;
        }

        const d = res.data || {};
        $('#username').text(d.username || 'User');
        $('#favCount').text(d.favoriteCount || 0);
        $('#viewCount').text(d.viewCount || 0);
        $('#reviewCount').text(d.reviewCount || 0);
        $('#recipeCount').text(d.recipeCount || 0);

        renderRecipes(d.recommended, '#recommendedContainer', 'No recommendations yet 🍳');
        renderRecipes(d.recent, '#recentContainer', 'No recent recipes 👀');
    }).fail(function() { console.log("Error loading dashboard."); });
}

function renderRecipes(list, container, emptyText) {
    if (!list || list.length === 0) {
        $(container).html('<div class="text-muted text-center py-4">' + emptyText + '</div>');
        return;
    }

    let html = '';
    list.forEach(function (r) {
        const rating = r.rating ? r.rating : 0;
        const prepTime = r.prepTime ? r.prepTime : 'N/A';
        let imgTag = '<div class="recipe-img"><i class="bi bi-image"></i></div>';
        if(r.image && r.image !== 'default.jpg') {
            imgTag = '<div class="recipe-img"><img src="' + r.image + '" style="width:100%; height:100%; object-fit:cover;"></div>';
        }

        html += 
        '<div class="col-md-3 col-sm-6 mb-4">' +
            '<div class="recipe-card h-100">' +
                imgTag +
                '<div class="recipe-body">' +
                    '<div class="recipe-title text-truncate">' + r.name + '</div>' +
                    '<div class="recipe-meta mb-2">' +
                        '<span class="text-warning">★ ' + rating + '</span> • ⏱ ' + prepTime + ' min' +
                    '</div>' +
                    '<a href="' + contextPath + '/recipe/view?id=' + r.id + '"' +
                       'class="btn btn-sm btn-outline-primary w-100">' +
                        'View Recipe' +
                    '</a>' +
                '</div>' +
            '</div>' +
        '</div>';
    });
    $(container).html(html);
}
</script>

</body>
</html>