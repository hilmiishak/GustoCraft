<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - Gustocraft</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.11.0/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        .profile-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 30px;
        }
        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: rgba(255,255,255,0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            margin: 0 auto 20px;
            border: 3px solid white;
        }
        .profile-name {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 5px;
        }
        .profile-email {
            opacity: 0.9;
            font-size: 16px;
        }
        .nav-tabs {
            border-bottom: 2px solid #e0e0e0;
            margin-bottom: 30px;
        }
        .nav-tabs .nav-link {
            color: #666;
            border: none;
            padding: 12px 0;
            margin-right: 30px;
            position: relative;
        }
        .nav-tabs .nav-link:after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 3px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            transition: width 0.3s;
        }
        .nav-tabs .nav-link:hover {
            color: #333;
        }
        .nav-tabs .nav-link.active {
            color: #667eea;
            background: none;
            border: none;
        }
        .nav-tabs .nav-link.active:after {
            width: 100%;
        }
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }
        .form-control, .form-select {
            padding: 10px 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        .card-section {
            background: white;
            padding: 25px;
            border-radius: 10px;
            border: 1px solid #e0e0e0;
            margin-bottom: 25px;
        }
        .card-section h5 {
            color: #333;
            font-weight: 700;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }
        .btn-outline-danger {
            color: #dc3545;
            border-color: #dc3545;
        }
        .btn-outline-danger:hover {
            background: #dc3545;
            border-color: #dc3545;
        }
        .alert {
            border-radius: 6px;
            border: none;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
        }
        .alert-danger {
            background: #f8d7da;
            color: #721c24;
        }
        .password-strength {
            height: 4px;
            border-radius: 2px;
            margin-top: 8px;
            background: #e0e0e0;
            overflow: hidden;
        }
        .strength-bar {
            height: 100%;
            width: 0%;
            transition: width 0.3s;
        }
        .strength-weak { background: #ff6b6b; }
        .strength-fair { background: #ffa500; }
        .strength-good { background: #4facfe; }
        .strength-strong { background: #43e97b; }
        .info-item {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
            align-items: center;
        }
        .info-item:last-child {
            border-bottom: none;
        }
        .info-label {
            font-weight: 600;
            color: #666;
        }
        .info-value {
            color: #333;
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
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/chatbot.jsp">AI Chef</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/views/favorites.jsp">Favorites</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/views/dashboard.jsp">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/views/profile.jsp">
                            <i class="bi bi-person"></i> Profile
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/auth/logout" onclick="return confirm('Logout?')">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container my-5">
        <!-- Profile Header -->
        <div class="profile-header">
            <div class="profile-avatar">
                <i class="bi bi-person-circle"></i>
            </div>
            <div class="profile-name" id="displayName">User Name</div>
            <div class="profile-email" id="displayEmail">user@example.com</div>
        </div>

        <!-- Alert Messages -->
        <div id="successAlert" class="alert alert-success alert-dismissible fade show" role="alert" style="display: none;">
            <i class="bi bi-check-circle me-2"></i>
            <span id="successMessage"></span>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <div id="errorAlert" class="alert alert-danger alert-dismissible fade show" role="alert" style="display: none;">
            <i class="bi bi-exclamation-circle me-2"></i>
            <span id="errorMessage"></span>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>

        <!-- Tabs -->
        <ul class="nav-tabs" role="tablist">
            <li class="nav-item">
                <a class="nav-link active" id="info-tab" data-bs-toggle="tab" href="#info-content">
                    <i class="bi bi-info-circle me-2"></i> Account Information
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" id="password-tab" data-bs-toggle="tab" href="#password-content">
                    <i class="bi bi-lock me-2"></i> Change Password
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" id="preferences-tab" data-bs-toggle="tab" href="#preferences-content">
                    <i class="bi bi-sliders me-2"></i> Preferences
                </a>
            </li>
        </ul>

        <!-- Tab Content -->
        <div class="tab-content">
            <!-- Account Information -->
            <div class="tab-pane fade show active" id="info-content">
                <div class="card-section">
                    <h5><i class="bi bi-person-badge me-2"></i> Personal Information</h5>
                    <form id="profileForm">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">First Name</label>
                                <input type="text" class="form-control" id="firstName" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Last Name</label>
                                <input type="text" class="form-control" id="lastName" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email Address</label>
                            <input type="email" class="form-control" id="email" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Username</label>
                            <input type="text" class="form-control" id="username" readonly>
                        </div>
                        <button type="button" class="btn btn-primary" onclick="updateProfile()">
                            <i class="bi bi-check-lg me-2"></i> Save Changes
                        </button>
                    </form>
                </div>

                <div class="card-section">
                    <h5><i class="bi bi-clock-history me-2"></i> Account Activity</h5>
                    <div class="info-item">
                        <span class="info-label">Member Since:</span>
                        <span class="info-value" id="joinDate">-</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Last Login:</span>
                        <span class="info-value" id="lastLogin">-</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Total Recipes Saved:</span>
                        <span class="info-value" id="totalRecipes">0</span>
                    </div>
                    <div class="info-item">
                        <span class="info-label">Reviews Written:</span>
                        <span class="info-value" id="totalReviews">0</span>
                    </div>
                </div>
            </div>

            <!-- Change Password -->
            <div class="tab-pane fade" id="password-content">
                <div class="card-section">
                    <h5><i class="bi bi-lock-fill me-2"></i> Update Your Password</h5>
                    <form id="passwordForm">
                        <div class="mb-3">
                            <label class="form-label">Current Password</label>
                            <input type="password" class="form-control" id="currentPassword" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">New Password</label>
                            <input type="password" class="form-control" id="newPassword" required onkeyup="checkPasswordStrength()">
                            <div class="password-strength">
                                <div class="strength-bar" id="strengthBar"></div>
                            </div>
                            <small id="strengthText" class="form-text text-muted">Password strength: <span id="strength">-</span></small>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Confirm New Password</label>
                            <input type="password" class="form-control" id="confirmPassword" required>
                            <small id="matchText" class="form-text" style="color: #999;"></small>
                        </div>
                        <div class="alert alert-info" style="font-size: 13px;">
                            <i class="bi bi-lightbulb me-2"></i>
                            Password must be at least 8 characters with uppercase, lowercase, numbers, and special characters.
                        </div>
                        <button type="button" class="btn btn-primary" onclick="updatePassword()">
                            <i class="bi bi-check-lg me-2"></i> Change Password
                        </button>
                    </form>
                </div>
            </div>

            <!-- Preferences -->
            <div class="tab-pane fade" id="preferences-content">
                <div class="card-section">
                    <h5><i class="bi bi-bell me-2"></i> Notification Settings</h5>
                    <div class="form-check form-switch mb-3">
                        <input class="form-check-input" type="checkbox" id="emailNotif" checked>
                        <label class="form-check-label" for="emailNotif">
                            Email notifications for new recipes
                        </label>
                    </div>
                    <div class="form-check form-switch mb-3">
                        <input class="form-check-input" type="checkbox" id="recommendNotif" checked>
                        <label class="form-check-label" for="recommendNotif">
                            Personalized recipe recommendations
                        </label>
                    </div>
                    <div class="form-check form-switch mb-3">
                        <input class="form-check-input" type="checkbox" id="reviewNotif">
                        <label class="form-check-label" for="reviewNotif">
                            Notifications when someone reviews my recipes
                        </label>
                    </div>
                </div>

                <div class="card-section">
                    <h5><i class="bi bi-gear me-2"></i> Cooking Preferences</h5>
                    <div class="mb-3">
                        <label class="form-label">Dietary Restrictions</label>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="vegetarian">
                            <label class="form-check-label" for="vegetarian">Vegetarian</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="vegan">
                            <label class="form-check-label" for="vegan">Vegan</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="glutenFree">
                            <label class="form-check-label" for="glutenFree">Gluten-Free</label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" id="dairyFree">
                            <label class="form-check-label" for="dairyFree">Dairy-Free</label>
                        </div>
                    </div>
                    <button type="button" class="btn btn-primary" onclick="savePreferences()">
                        <i class="bi bi-check-lg me-2"></i> Save Preferences
                    </button>
                </div>

                <div class="card-section" style="border-color: #ffebee;">
                    <h5 style="color: #dc3545;"><i class="bi bi-exclamation-triangle me-2"></i> Danger Zone</h5>
                    <p class="text-muted mb-3">Deleting your account is permanent and cannot be undone.</p>
                    <button type="button" class="btn btn-outline-danger" onclick="deleteAccount()">
                        <i class="bi bi-trash me-2"></i> Delete Account
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            loadProfileData();
        });

        function loadProfileData() {
            $.ajax({
                url: '${pageContext.request.contextPath}/auth/profile',
                type: 'GET',
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        const user = response.data;
                        $('#displayName').text((user.firstName || 'User') + ' ' + (user.lastName || ''));
                        $('#displayEmail').text(user.email || '');
                        $('#firstName').val(user.firstName || '');
                        $('#lastName').val(user.lastName || '');
                        $('#email').val(user.email || '');
                        $('#username').val(user.username || '');
                        $('#joinDate').text(new Date(user.createdAt).toLocaleDateString());
                        $('#lastLogin').text(user.lastLogin ? new Date(user.lastLogin).toLocaleDateString() : 'Never');
                        $('#totalRecipes').text(user.favoriteCount || 0);
                        $('#totalReviews').text(user.reviewCount || 0);
                    }
                }
            });
        }

        function updateProfile() {
            const firstName = $('#firstName').val().trim();
            const lastName = $('#lastName').val().trim();
            const email = $('#email').val().trim();

            if (!firstName || !lastName || !email) {
                showError('Please fill in all fields');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/auth/updateProfile',
                type: 'POST',
                data: {
                    firstName: firstName,
                    lastName: lastName,
                    email: email
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        showSuccess('Profile updated successfully!');
                        loadProfileData();
                    } else {
                        showError(response.message || 'Failed to update profile');
                    }
                },
                error: function() {
                    showError('Error updating profile');
                }
            });
        }

        function updatePassword() {
            const current = $('#currentPassword').val();
            const newPass = $('#newPassword').val();
            const confirm = $('#confirmPassword').val();

            if (!current || !newPass || !confirm) {
                showError('Please fill in all password fields');
                return;
            }

            if (newPass !== confirm) {
                showError('Passwords do not match');
                return;
            }

            if (newPass.length < 8) {
                showError('Password must be at least 8 characters');
                return;
            }

            $.ajax({
                url: '${pageContext.request.contextPath}/auth/changePassword',
                type: 'POST',
                data: {
                    currentPassword: current,
                    newPassword: newPass
                },
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        showSuccess('Password changed successfully!');
                        document.getElementById('passwordForm').reset();
                        $('#strengthBar').css('width', '0%');
                        $('#strength').text('-');
                    } else {
                        showError(response.message || 'Failed to change password');
                    }
                },
                error: function() {
                    showError('Error changing password');
                }
            });
        }

        function savePreferences() {
            const preferences = {
                emailNotifications: $('#emailNotif').is(':checked'),
                recommendations: $('#recommendNotif').is(':checked'),
                reviewNotifications: $('#reviewNotif').is(':checked'),
                vegetarian: $('#vegetarian').is(':checked'),
                vegan: $('#vegan').is(':checked'),
                glutenFree: $('#glutenFree').is(':checked'),
                dairyFree: $('#dairyFree').is(':checked')
            };

            $.ajax({
                url: '${pageContext.request.contextPath}/auth/savePreferences',
                type: 'POST',
                data: JSON.stringify(preferences),
                contentType: 'application/json',
                dataType: 'json',
                success: function(response) {
                    if (response.success) {
                        showSuccess('Preferences saved successfully!');
                    }
                },
                error: function() {
                    showError('Error saving preferences');
                }
            });
        }

        function checkPasswordStrength() {
            const password = $('#newPassword').val();
            const confirmPass = $('#confirmPassword').val();
            let strength = 0;
            let strengthText = 'Weak';
            let strengthClass = 'strength-weak';

            if (password.length >= 8) strength += 1;
            if (/[a-z]/.test(password)) strength += 1;
            if (/[A-Z]/.test(password)) strength += 1;
            if (/[0-9]/.test(password)) strength += 1;
            if (/[^a-zA-Z0-9]/.test(password)) strength += 1;

            if (strength >= 5) { strengthText = 'Strong'; strengthClass = 'strength-strong'; }
            else if (strength >= 4) { strengthText = 'Good'; strengthClass = 'strength-good'; }
            else if (strength >= 2) { strengthText = 'Fair'; strengthClass = 'strength-fair'; }
            else { strengthText = 'Weak'; strengthClass = 'strength-weak'; }

            $('#strength').text(strengthText);
            $('#strengthBar').removeClass('strength-weak strength-fair strength-good strength-strong').addClass(strengthClass);
            $('#strengthBar').css('width', (strength * 20) + '%');

            if (confirmPass) {
                if (password === confirmPass) {
                    $('#matchText').text('✓ Passwords match').css('color', '#43e97b');
                } else {
                    $('#matchText').text('✗ Passwords do not match').css('color', '#ff6b6b');
                }
            }
        }

        function deleteAccount() {
            if (confirm('Are you sure you want to delete your account? This action cannot be undone.')) {
                if (confirm('Type "DELETE" to confirm permanently deleting your account.')) {
                    $.ajax({
                        url: '${pageContext.request.contextPath}/auth/deleteAccount',
                        type: 'POST',
                        dataType: 'json',
                        success: function(response) {
                            if (response.success) {
                                showSuccess('Account deleted. Redirecting...');
                                setTimeout(() => {
                                    window.location.href = '${pageContext.request.contextPath}/';
                                }, 2000);
                            }
                        }
                    });
                }
            }
        }

        function showSuccess(message) {
            $('#successMessage').text(message);
            $('#successAlert').show();
            setTimeout(() => $('#successAlert').fadeOut(), 4000);
        }

        function showError(message) {
            $('#errorMessage').text(message);
            $('#errorAlert').show();
            setTimeout(() => $('#errorAlert').fadeOut(), 4000);
        }

        $('#newPassword').on('keyup', checkPasswordStrength);
        $('#confirmPassword').on('keyup', checkPasswordStrength);
    </script>
</body>
</html>
