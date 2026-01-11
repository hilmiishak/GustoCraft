/**
 * GUSTOCRAFT - Main JavaScript Utilities
 * ============================================================================
 * Provides utility functions for form validation, AJAX handling, UI interactions
 */

// ============================================================================
// FORM VALIDATION
// ============================================================================

/**
 * Validates email format
 * @param {string} email - Email to validate
 * @returns {boolean} - True if valid email
 */
function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

/**
 * Validates password strength
 * @param {string} password - Password to validate
 * @returns {object} - { strength: number, score: string }
 */
function getPasswordStrength(password) {
    let strength = 0;
    
    if (password.length >= 8) strength++;
    if (/[a-z]/.test(password)) strength++;
    if (/[A-Z]/.test(password)) strength++;
    if (/[0-9]/.test(password)) strength++;
    if (/[^a-zA-Z0-9]/.test(password)) strength++;
    
    let score = 'Weak';
    if (strength >= 5) score = 'Strong';
    else if (strength >= 4) score = 'Good';
    else if (strength >= 2) score = 'Fair';
    
    return { strength, score };
}

/**
 * Validates username (3-20 alphanumeric/underscore/dash)
 * @param {string} username - Username to validate
 * @returns {boolean} - True if valid
 */
function isValidUsername(username) {
    const usernameRegex = /^[a-zA-Z0-9_-]{3,20}$/;
    return usernameRegex.test(username);
}

/**
 * Sanitizes HTML input to prevent XSS
 * @param {string} text - Text to sanitize
 * @returns {string} - Sanitized text
 */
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

/**
 * Validates form inputs
 * @param {object} formData - Object with field names and values
 * @param {object} rules - Validation rules
 * @returns {object} - { valid: boolean, errors: object }
 */
function validateForm(formData, rules) {
    const errors = {};
    
    for (const [field, rule] of Object.entries(rules)) {
        const value = formData[field];
        
        if (rule.required && (!value || value.trim() === '')) {
            errors[field] = `${rule.label || field} is required`;
            continue;
        }
        
        if (rule.type === 'email' && value && !isValidEmail(value)) {
            errors[field] = 'Invalid email format';
        }
        
        if (rule.type === 'password' && value) {
            const strength = getPasswordStrength(value);
            if (strength.strength < 3) {
                errors[field] = 'Password is too weak';
            }
        }
        
        if (rule.minLength && value && value.length < rule.minLength) {
            errors[field] = `Minimum ${rule.minLength} characters required`;
        }
        
        if (rule.maxLength && value && value.length > rule.maxLength) {
            errors[field] = `Maximum ${rule.maxLength} characters allowed`;
        }
        
        if (rule.custom && !rule.custom(value)) {
            errors[field] = rule.customMessage || 'Invalid input';
        }
    }
    
    return {
        valid: Object.keys(errors).length === 0,
        errors
    };
}

/**
 * Displays form validation errors
 * @param {object} errors - Error object from validateForm
 * @param {string} containerSelector - CSS selector for error container
 */
function displayFormErrors(errors, containerSelector) {
    const container = document.querySelector(containerSelector);
    if (!container) return;
    
    container.innerHTML = '';
    
    for (const [field, message] of Object.entries(errors)) {
        const errorDiv = document.createElement('div');
        errorDiv.className = 'alert alert-danger mb-3';
        errorDiv.innerHTML = `<i class="bi bi-exclamation-circle me-2"></i>${message}`;
        container.appendChild(errorDiv);
        
        // Highlight field
        const fieldElement = document.querySelector(`[name="${field}"]`);
        if (fieldElement) {
            fieldElement.classList.add('is-invalid');
        }
    }
}

// ============================================================================
// AJAX UTILITIES
// ============================================================================

/**
 * Wrapper for AJAX requests with error handling
 * @param {object} options - AJAX options
 * @param {function} onSuccess - Success callback
 * @param {function} onError - Error callback
 */
function ajaxRequest(options, onSuccess, onError) {
    $.ajax({
        ...options,
        dataType: options.dataType || 'json',
        success: function(response) {
            if (response.success) {
                if (onSuccess) onSuccess(response);
            } else {
                const errorMsg = response.message || 'An error occurred';
                if (onError) onError(errorMsg);
                else showNotification(errorMsg, 'error');
            }
        },
        error: function(xhr, status, error) {
            const errorMsg = xhr.responseJSON?.message || error || 'Request failed';
            if (onError) onError(errorMsg);
            else showNotification(errorMsg, 'error');
        }
    });
}

/**
 * POST request helper
 * @param {string} url - Request URL
 * @param {object} data - Data to send
 * @param {function} callback - Success callback
 */
function postData(url, data, callback) {
    ajaxRequest({
        url: url,
        type: 'POST',
        data: JSON.stringify(data),
        contentType: 'application/json'
    }, callback);
}

/**
 * GET request helper
 * @param {string} url - Request URL
 * @param {function} callback - Success callback
 */
function getData(url, callback) {
    ajaxRequest({
        url: url,
        type: 'GET'
    }, callback);
}

// ============================================================================
// UI NOTIFICATIONS
// ============================================================================

/**
 * Shows a notification/toast
 * @param {string} message - Notification message
 * @param {string} type - 'success', 'error', 'warning', 'info'
 * @param {number} duration - Duration in ms (0 = manual close)
 */
function showNotification(message, type = 'info', duration = 4000) {
    const toastContainer = document.getElementById('toastContainer');
    if (!toastContainer) {
        const container = document.createElement('div');
        container.id = 'toastContainer';
        container.style.cssText = `
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 9999;
        `;
        document.body.appendChild(container);
    }
    
    const icons = {
        success: 'bi-check-circle',
        error: 'bi-exclamation-circle',
        warning: 'bi-exclamation-triangle',
        info: 'bi-info-circle'
    };
    
    const colors = {
        success: '#d4edda',
        error: '#f8d7da',
        warning: '#fff3cd',
        info: '#d1ecf1'
    };
    
    const textColors = {
        success: '#155724',
        error: '#721c24',
        warning: '#856404',
        info: '#0c5460'
    };
    
    const toast = document.createElement('div');
    toast.className = 'alert alert-dismissible fade show';
    toast.style.cssText = `
        background: ${colors[type]};
        color: ${textColors[type]};
        border: none;
        margin-bottom: 10px;
        animation: slideIn 0.3s ease;
    `;
    toast.innerHTML = `
        <i class="bi ${icons[type]} me-2"></i>${escapeHtml(message)}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    `;
    
    document.getElementById('toastContainer').appendChild(toast);
    
    if (duration > 0) {
        setTimeout(() => {
            toast.remove();
        }, duration);
    }
}

/**
 * Shows a modal dialog
 * @param {string} title - Modal title
 * @param {string} message - Modal message
 * @param {object} buttons - Button configuration
 */
function showModal(title, message, buttons = {}) {
    const html = `
        <div class="modal fade" id="customModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">${escapeHtml(title)}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        ${message}
                    </div>
                    <div class="modal-footer">
                        ${buttons.ok ? `<button type="button" class="btn btn-primary" data-bs-dismiss="modal">${buttons.ok}</button>` : ''}
                        ${buttons.cancel ? `<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">${buttons.cancel}</button>` : ''}
                    </div>
                </div>
            </div>
        </div>
    `;
    
    document.body.insertAdjacentHTML('beforeend', html);
    const modal = new bootstrap.Modal(document.getElementById('customModal'));
    modal.show();
    
    document.getElementById('customModal').addEventListener('hidden.bs.modal', () => {
        document.getElementById('customModal').remove();
    });
}

// ============================================================================
// DATA FORMATTING
// ============================================================================

/**
 * Formats a date to readable string
 * @param {string|Date} date - Date to format
 * @param {string} format - 'short', 'long', 'time'
 * @returns {string} - Formatted date
 */
function formatDate(date, format = 'short') {
    const d = new Date(date);
    
    const options = {
        short: { month: 'short', day: 'numeric', year: 'numeric' },
        long: { weekday: 'long', month: 'long', day: 'numeric', year: 'numeric' },
        time: { month: 'short', day: 'numeric', year: 'numeric', hour: '2-digit', minute: '2-digit' }
    };
    
    return d.toLocaleDateString('en-US', options[format] || options.short);
}

/**
 * Formats a time duration
 * @param {number} minutes - Duration in minutes
 * @returns {string} - Formatted duration (e.g., "1h 30m")
 */
function formatDuration(minutes) {
    if (minutes < 60) return `${minutes}m`;
    const hours = Math.floor(minutes / 60);
    const mins = minutes % 60;
    return mins > 0 ? `${hours}h ${mins}m` : `${hours}h`;
}

/**
 * Formats a rating as stars
 * @param {number} rating - Rating value (0-5)
 * @returns {string} - Star rating string
 */
function formatStars(rating) {
    const fullStars = Math.floor(rating);
    const hasHalfStar = rating % 1 >= 0.5;
    let stars = '';
    
    for (let i = 0; i < fullStars; i++) stars += '★';
    if (hasHalfStar) stars += '☆';
    for (let i = stars.length; i < 5; i++) stars += '☆';
    
    return stars;
}

/**
 * Formats a number as currency
 * @param {number} amount - Amount to format
 * @param {string} currency - Currency code (default: 'USD')
 * @returns {string} - Formatted currency
 */
function formatCurrency(amount, currency = 'USD') {
    return new Intl.NumberFormat('en-US', {
        style: 'currency',
        currency: currency
    }).format(amount);
}

// ============================================================================
// DOM UTILITIES
// ============================================================================

/**
 * Gets query parameter from URL
 * @param {string} name - Parameter name
 * @returns {string|null} - Parameter value
 */
function getQueryParam(name) {
    const params = new URLSearchParams(window.location.search);
    return params.get(name);
}

/**
 * Sets multiple attributes on element
 * @param {Element} element - DOM element
 * @param {object} attributes - Attributes to set
 */
function setAttributes(element, attributes) {
    for (const [key, value] of Object.entries(attributes)) {
        element.setAttribute(key, value);
    }
}

/**
 * Removes a class from element
 * @param {Element} element - DOM element
 * @param {string} className - Class name to remove
 */
function removeClass(element, className) {
    element.classList.remove(className);
}

/**
 * Adds a class to element
 * @param {Element} element - DOM element
 * @param {string} className - Class name to add
 */
function addClass(element, className) {
    element.classList.add(className);
}

/**
 * Toggles a class on element
 * @param {Element} element - DOM element
 * @param {string} className - Class name to toggle
 */
function toggleClass(element, className) {
    element.classList.toggle(className);
}

/**
 * Disables a form
 * @param {Element} form - Form element
 */
function disableForm(form) {
    form.querySelectorAll('input, button, select, textarea').forEach(field => {
        field.disabled = true;
    });
}

/**
 * Enables a form
 * @param {Element} form - Form element
 */
function enableForm(form) {
    form.querySelectorAll('input, button, select, textarea').forEach(field => {
        field.disabled = false;
    });
}

// ============================================================================
// AUTOCOMPLETE
// ============================================================================

/**
 * Sets up autocomplete for input field
 * @param {string} inputSelector - Input field selector
 * @param {string} url - API endpoint for autocomplete suggestions
 * @param {function} onSelect - Callback when item is selected
 */
function setupAutocomplete(inputSelector, url, onSelect) {
    const input = document.querySelector(inputSelector);
    if (!input) return;
    
    const suggestionsDiv = document.createElement('div');
    suggestionsDiv.className = 'autocomplete-suggestions';
    suggestionsDiv.style.cssText = `
        position: absolute;
        background: white;
        border: 1px solid #e0e0e0;
        border-top: none;
        max-height: 200px;
        overflow-y: auto;
        display: none;
        width: 100%;
        z-index: 1000;
        border-radius: 0 0 6px 6px;
    `;
    
    input.parentNode.insertBefore(suggestionsDiv, input.nextSibling);
    input.style.borderRadius = '6px 6px 0 0';
    
    let timeout;
    input.addEventListener('input', function() {
        clearTimeout(timeout);
        const query = this.value.trim();
        
        if (query.length < 2) {
            suggestionsDiv.style.display = 'none';
            return;
        }
        
        timeout = setTimeout(() => {
            $.ajax({
                url: url,
                data: { q: query },
                success: function(response) {
                    suggestionsDiv.innerHTML = '';
                    
                    if (response.data && response.data.length > 0) {
                        response.data.forEach(item => {
                            const div = document.createElement('div');
                            div.style.cssText = `
                                padding: 10px;
                                border-bottom: 1px solid #f0f0f0;
                                cursor: pointer;
                            `;
                            div.innerHTML = item.name || item;
                            div.addEventListener('click', () => {
                                input.value = item.name || item;
                                suggestionsDiv.style.display = 'none';
                                if (onSelect) onSelect(item);
                            });
                            div.addEventListener('mouseover', () => {
                                div.style.background = '#f0f0f0';
                            });
                            div.addEventListener('mouseout', () => {
                                div.style.background = 'white';
                            });
                            suggestionsDiv.appendChild(div);
                        });
                        suggestionsDiv.style.display = 'block';
                    }
                }
            });
        }, 300);
    });
    
    document.addEventListener('click', function(e) {
        if (e.target !== input) {
            suggestionsDiv.style.display = 'none';
        }
    });
}

// ============================================================================
// LOCAL STORAGE
// ============================================================================

/**
 * Gets value from localStorage
 * @param {string} key - Storage key
 * @returns {*} - Stored value
 */
function getStorageValue(key) {
    const value = localStorage.getItem(key);
    try {
        return JSON.parse(value);
    } catch {
        return value;
    }
}

/**
 * Sets value in localStorage
 * @param {string} key - Storage key
 * @param {*} value - Value to store
 */
function setStorageValue(key, value) {
    localStorage.setItem(key, JSON.stringify(value));
}

/**
 * Removes value from localStorage
 * @param {string} key - Storage key
 */
function removeStorageValue(key) {
    localStorage.removeItem(key);
}

// ============================================================================
// INITIALIZATION
// ============================================================================

/**
 * Initialize global event listeners and setup
 */
document.addEventListener('DOMContentLoaded', function() {
    // Setup CSRF protection if needed
    setupCsrfProtection();
    
    // Setup form validation
    setupFormValidation();
    
    // Setup alerts
    setupAlertAutoClose();
});

function setupCsrfProtection() {
    // Add CSRF token to all AJAX requests
    const token = document.querySelector('meta[name="csrf-token"]');
    if (token) {
        $.ajaxSetup({
            beforeSend: function(xhr) {
                xhr.setRequestHeader('X-CSRF-Token', token.content);
            }
        });
    }
}

function setupFormValidation() {
    // Add client-side validation to all forms
    document.querySelectorAll('form').forEach(form => {
        form.addEventListener('submit', function(e) {
            // Validate on submit if needed
        });
    });
}

function setupAlertAutoClose() {
    // Auto-close alerts
    document.querySelectorAll('.alert').forEach(alert => {
        if (alert.dataset.autoClose !== 'false') {
            setTimeout(() => {
                alert.remove();
            }, 5000);
        }
    });
}
