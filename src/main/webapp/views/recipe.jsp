<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${recipe.title} - Gustocraft</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.2/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.0/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body>

    <div class="container mt-4">
        <a href="javascript:history.back()" class="btn btn-outline-secondary mb-3">
            <i class="bi bi-arrow-left"></i> Back
        </a>
    </div>

    <div class="container">
        <div class="row">
            <div class="col-lg-6">
                <img src="${recipe.imageUrl}" alt="${recipe.title}" class="img-fluid rounded shadow-sm w-100 mb-3">
                
                <c:if test="${not empty sessionScope.user || not empty sessionScope.userId}">
                    <div class="d-grid gap-2">
                        <c:choose>
                            <c:when test="${isFavorited}">
                                <button id="favoriteBtn" class="btn btn-danger btn-lg">
                                    <i class="bi bi-heart-fill"></i> Remove from Favorites
                                </button>
                            </c:when>
                            <c:otherwise>
                                <button id="favoriteBtn" class="btn btn-outline-danger btn-lg">
                                    <i class="bi bi-heart"></i> Add to Favorites
                                </button>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
                
                <c:if test="${empty sessionScope.user && empty sessionScope.userId}">
                    <a href="${pageContext.request.contextPath}/views/login.jsp" class="btn btn-outline-primary w-100">
                        Login to Add to Favorites
                    </a>
                </c:if>
            </div>

            <div class="col-lg-6">
                <h1 class="display-5 fw-bold">${recipe.title}</h1>
                <div class="mb-3">
                    <span class="badge bg-warning text-dark">${recipe.difficulty}</span>
                    <span class="badge bg-info text-dark">${recipe.cuisine}</span>
                    <span class="badge bg-secondary"><i class="bi bi-eye"></i> ${recipe.viewCount} Views</span>
                </div>

                <div class="alert alert-light">
                    <div class="row text-center">
                        <div class="col-3"><strong>Prep</strong><br>${recipe.prepTimeMinutes}m</div>
                        <div class="col-3"><strong>Cook</strong><br>${recipe.cookTimeMinutes}m</div>
                        <div class="col-3"><strong>Serves</strong><br>${recipe.servings}</div>
                        <div class="col-3"><strong>Cals</strong><br>${recipe.caloriesPerServing}</div>
                    </div>
                </div>
                
                <p class="lead fs-6">${recipe.description}</p>
            </div>
        </div>

        <hr class="my-5">

        <div class="row">
            <div class="col-md-6">
                <h3>Ingredients</h3>
                <ul class="list-group">
                    <c:forEach var="ing" items="${ingredients}">
                        <li class="list-group-item">
                            <strong>${ing.quantity} ${ing.unit}</strong> ${ing.ingredientName}
                            <c:if test="${!empty ing.notes}"><small class="text-muted">(${ing.notes})</small></c:if>
                        </li>
                    </c:forEach>
                </ul>
            </div>
            <div class="col-md-6">
                <h3>Instructions</h3>
                <p style="white-space: pre-line;">${recipe.instructions}</p>
            </div>
        </div>

        <hr class="my-5">

        <div class="row mb-5">
            <div class="col-12 mb-4">
                <h3>Reviews <span class="text-muted">(${recipe.reviewCount})</span></h3>
            </div>

            <div class="col-md-7">
                <c:forEach var="review" items="${reviews}">
                    <div class="card mb-3 shadow-sm border-0">
                        <div class="card-body">
                            <div class="d-flex justify-content-between">
                                <h6 class="fw-bold">${review.userName}</h6>
                                <span class="text-warning"><i class="bi bi-star-fill"></i> ${review.rating}/5</span>
                            </div>
                            <h6 class="text-primary small mt-1">${review.title}</h6>
                            <p class="card-text mb-1">${review.comment}</p>
                            <small class="text-muted">${review.createdAt}</small>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty reviews}">
                    <p class="text-muted">No reviews yet. Be the first!</p>
                </c:if>
            </div>

            <div class="col-md-5">
                <c:if test="${(not empty sessionScope.user || not empty sessionScope.userId) && userReview == null}">
                    <div class="card shadow-sm">
                        <div class="card-header bg-white">Write a Review</div>
                        <div class="card-body">
                            <form action="${pageContext.request.contextPath}/recipe/addReview" method="post">
                                <input type="hidden" name="recipeId" value="${recipe.recipeId}">
                                <div class="mb-3">
                                    <label>Rating</label>
                                    <select class="form-select" name="rating" required>
                                        <option value="5">5 - Excellent</option>
                                        <option value="4">4 - Good</option>
                                        <option value="3">3 - Average</option>
                                        <option value="2">2 - Poor</option>
                                        <option value="1">1 - Terrible</option>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <input type="text" class="form-control" name="title" placeholder="Title" required>
                                </div>
                                <div class="mb-3">
                                    <textarea class="form-control" name="comment" rows="3" placeholder="Share your thoughts..."></textarea>
                                </div>
                                <button type="submit" class="btn btn-dark w-100">Submit Review</button>
                            </form>
                        </div>
                    </div>
                </c:if>
                
                <c:if test="${userReview != null}">
                    <div class="alert alert-success">
                        <i class="bi bi-check-circle-fill"></i> You have already reviewed this recipe.
                    </div>
                </c:if>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const favoriteBtn = document.getElementById('favoriteBtn');
        if (favoriteBtn) {
            favoriteBtn.addEventListener('click', function() {
                const btn = this;
                const recipeId = ${recipe.recipeId}; 
                
                fetch('${pageContext.request.contextPath}/recipe/toggleFavorite', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'recipeId=' + recipeId
                })
                .then(r => r.json())
                .then(data => {
                    if (data.isFavorite) {
                        btn.classList.remove('btn-outline-danger');
                        btn.classList.add('btn-danger');
                        btn.innerHTML = '<i class="bi bi-heart-fill"></i> Remove from Favorites';
                    } else {
                        btn.classList.remove('btn-danger');
                        btn.classList.add('btn-outline-danger');
                        btn.innerHTML = '<i class="bi bi-heart"></i> Add to Favorites';
                    }
                })
                .catch(err => console.error(err));
            });
        }
    </script>
</body>
</html>