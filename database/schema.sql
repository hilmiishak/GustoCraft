-- ============================================================================
-- GUSTOCRAFT DATABASE SCHEMA
-- Version: 1.0
-- Database: MySQL 8.0+
-- Description: Normalized (3NF) database schema for recipe recommendation system
-- ============================================================================

-- Drop database if exists and create fresh
DROP DATABASE IF EXISTS gustocraft;
CREATE DATABASE gustocraft CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE gustocraft;

-- ============================================================================
-- TABLE 1: CATEGORIES
-- Purpose: Recipe categories for organization and filtering
-- Normalization: Independent entity, no transitive dependencies
-- ============================================================================
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    icon_class VARCHAR(50) DEFAULT 'bi-tag',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_category_name (name)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 2: USERS
-- Purpose: Store user account information
-- Normalization: No partial or transitive dependencies
-- Security: Passwords are stored as BCrypt hashes
-- ============================================================================
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role ENUM('USER', 'ADMIN') DEFAULT 'USER',
    profile_image VARCHAR(255) DEFAULT '/assets/images/default-avatar.png',
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    email_verified BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_user_email (email),
    INDEX idx_user_username (username),
    INDEX idx_user_role (role)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 3: INGREDIENTS
-- Purpose: Master list of all ingredients
-- Normalization: Independent entity, single source of truth for ingredient data
-- ============================================================================
CREATE TABLE ingredients (
    ingredient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50),  -- e.g., 'vegetable', 'meat', 'dairy', 'spice'
    unit VARCHAR(30) DEFAULT 'piece',  -- default measurement unit
    calories_per_100g DECIMAL(6,2),
    image_url VARCHAR(255),
    is_common BOOLEAN DEFAULT FALSE,  -- commonly used ingredients
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_ingredient_name (name),
    INDEX idx_ingredient_category (category),
    INDEX idx_ingredient_common (is_common)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 4: RECIPES
-- Purpose: Store recipe information
-- Normalization: References category_id (no category data duplication)
-- ============================================================================
CREATE TABLE recipes (
    recipe_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    slug VARCHAR(170) NOT NULL UNIQUE,  -- URL-friendly title
    description TEXT NOT NULL,
    instructions TEXT NOT NULL,  -- Step-by-step cooking instructions
    category_id INT NOT NULL,
    author_id INT,  -- NULL if system-generated or imported
    prep_time_minutes INT NOT NULL DEFAULT 0,
    cook_time_minutes INT NOT NULL DEFAULT 0,
    servings INT NOT NULL DEFAULT 4,
    difficulty ENUM('EASY', 'MEDIUM', 'HARD') DEFAULT 'MEDIUM',
    cuisine VARCHAR(50),  -- e.g., 'Italian', 'Malaysian', 'Chinese'
    image_url VARCHAR(255) DEFAULT '/assets/images/default-recipe.jpg',
    video_url VARCHAR(255),
    calories_per_serving INT,
    is_vegetarian BOOLEAN DEFAULT FALSE,
    is_vegan BOOLEAN DEFAULT FALSE,
    is_gluten_free BOOLEAN DEFAULT FALSE,
    is_featured BOOLEAN DEFAULT FALSE,
    view_count INT DEFAULT 0,
    status ENUM('DRAFT', 'PUBLISHED', 'ARCHIVED') DEFAULT 'PUBLISHED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT,
    FOREIGN KEY (author_id) REFERENCES users(user_id) ON DELETE SET NULL,
    
    INDEX idx_recipe_title (title),
    INDEX idx_recipe_slug (slug),
    INDEX idx_recipe_category (category_id),
    INDEX idx_recipe_author (author_id),
    INDEX idx_recipe_difficulty (difficulty),
    INDEX idx_recipe_cuisine (cuisine),
    INDEX idx_recipe_featured (is_featured),
    INDEX idx_recipe_status (status),
    FULLTEXT INDEX ft_recipe_search (title, description)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 5: RECIPE_INGREDIENTS (Junction Table)
-- Purpose: Many-to-many relationship between recipes and ingredients
-- Normalization: Removes repeating groups, each row represents one ingredient in one recipe
-- ============================================================================
CREATE TABLE recipe_ingredients (
    recipe_ingredient_id INT PRIMARY KEY AUTO_INCREMENT,
    recipe_id INT NOT NULL,
    ingredient_id INT NOT NULL,
    quantity DECIMAL(8,2) NOT NULL,
    unit VARCHAR(30) NOT NULL,  -- 'cups', 'tbsp', 'grams', 'pieces'
    notes VARCHAR(100),  -- 'finely chopped', 'optional', etc.
    is_optional BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE RESTRICT,
    
    UNIQUE KEY uk_recipe_ingredient (recipe_id, ingredient_id),
    INDEX idx_ri_recipe (recipe_id),
    INDEX idx_ri_ingredient (ingredient_id)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 6: FAVORITES
-- Purpose: Track user favorite recipes
-- Normalization: Junction table for many-to-many user-recipe relationship
-- ============================================================================
CREATE TABLE favorites (
    favorite_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    recipe_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_user_recipe_favorite (user_id, recipe_id),
    INDEX idx_favorite_user (user_id),
    INDEX idx_favorite_recipe (recipe_id)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 7: REVIEWS
-- Purpose: Store user reviews and ratings for recipes
-- Normalization: Each review is independent, references user and recipe
-- ============================================================================
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    recipe_id INT NOT NULL,
    rating TINYINT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title VARCHAR(100),
    comment TEXT,
    is_verified BOOLEAN DEFAULT FALSE,  -- User actually made the recipe
    helpful_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_user_recipe_review (user_id, recipe_id),  -- One review per user per recipe
    INDEX idx_review_recipe (recipe_id),
    INDEX idx_review_user (user_id),
    INDEX idx_review_rating (rating)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 8: USER_SESSIONS
-- Purpose: Track active user sessions for security
-- Normalization: Independent entity for session management
-- ============================================================================
CREATE TABLE user_sessions (
    session_id VARCHAR(128) PRIMARY KEY,
    user_id INT NOT NULL,
    ip_address VARCHAR(45),
    user_agent VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP NOT NULL,
    is_valid BOOLEAN DEFAULT TRUE,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    
    INDEX idx_session_user (user_id),
    INDEX idx_session_expires (expires_at),
    INDEX idx_session_valid (is_valid)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 9: CHAT_HISTORY
-- Purpose: Store AI chatbot conversation history
-- Normalization: Each message is independent, references user
-- ============================================================================
CREATE TABLE chat_history (
    chat_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,  -- NULL for anonymous users
    session_id VARCHAR(128),
    message_type ENUM('USER', 'AI') NOT NULL,
    message TEXT NOT NULL,
    context_type ENUM('GENERAL', 'RECIPE_SUGGESTION', 'COOKING_HELP', 'SUBSTITUTION') DEFAULT 'GENERAL',
    related_recipe_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    FOREIGN KEY (related_recipe_id) REFERENCES recipes(recipe_id) ON DELETE SET NULL,
    
    INDEX idx_chat_user (user_id),
    INDEX idx_chat_session (session_id),
    INDEX idx_chat_context (context_type)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 10: RECIPE_VIEWS (Analytics)
-- Purpose: Track recipe view analytics
-- Normalization: Each view event is independent
-- ============================================================================
CREATE TABLE recipe_views (
    view_id INT PRIMARY KEY AUTO_INCREMENT,
    recipe_id INT NOT NULL,
    user_id INT,  -- NULL for anonymous views
    session_id VARCHAR(128),
    ip_address VARCHAR(45),
    viewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (recipe_id) REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    
    INDEX idx_view_recipe (recipe_id),
    INDEX idx_view_user (user_id),
    INDEX idx_view_date (viewed_at)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 11: SEARCH_HISTORY
-- Purpose: Track user searches for analytics and suggestions
-- Normalization: Each search is independent
-- ============================================================================
CREATE TABLE search_history (
    search_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    search_query VARCHAR(255) NOT NULL,
    ingredients_searched TEXT,  -- JSON array of ingredient IDs
    results_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL,
    
    INDEX idx_search_user (user_id),
    INDEX idx_search_query (search_query),
    INDEX idx_search_date (created_at)
) ENGINE=InnoDB;

-- ============================================================================
-- TABLE 12: INGREDIENT_SUBSTITUTIONS
-- Purpose: Store known ingredient substitutions
-- Normalization: Many-to-many self-referencing for ingredients
-- ============================================================================
CREATE TABLE ingredient_substitutions (
    substitution_id INT PRIMARY KEY AUTO_INCREMENT,
    original_ingredient_id INT NOT NULL,
    substitute_ingredient_id INT NOT NULL,
    ratio VARCHAR(50),  -- e.g., '1:1', '2:1'
    notes TEXT,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (original_ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE,
    FOREIGN KEY (substitute_ingredient_id) REFERENCES ingredients(ingredient_id) ON DELETE CASCADE,
    
    UNIQUE KEY uk_substitution (original_ingredient_id, substitute_ingredient_id),
    INDEX idx_sub_original (original_ingredient_id),
    INDEX idx_sub_substitute (substitute_ingredient_id)
) ENGINE=InnoDB;

-- ============================================================================
-- VIEWS FOR COMMON QUERIES
-- ============================================================================

-- View: Recipe with average rating
CREATE VIEW v_recipe_ratings AS
SELECT 
    r.recipe_id,
    r.title,
    r.slug,
    COUNT(rv.review_id) AS review_count,
    COALESCE(AVG(rv.rating), 0) AS avg_rating,
    r.view_count
FROM recipes r
LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id
WHERE r.status = 'PUBLISHED'
GROUP BY r.recipe_id, r.title, r.slug, r.view_count;

-- View: Popular recipes (for dashboard)
CREATE VIEW v_popular_recipes AS
SELECT 
    r.*,
    c.name AS category_name,
    COALESCE(AVG(rv.rating), 0) AS avg_rating,
    COUNT(DISTINCT rv.review_id) AS review_count,
    COUNT(DISTINCT f.favorite_id) AS favorite_count
FROM recipes r
JOIN categories c ON r.category_id = c.category_id
LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id
LEFT JOIN favorites f ON r.recipe_id = f.recipe_id
WHERE r.status = 'PUBLISHED'
GROUP BY r.recipe_id
ORDER BY (r.view_count * 0.3 + COALESCE(AVG(rv.rating), 0) * 20 + COUNT(DISTINCT f.favorite_id) * 2) DESC;

-- View: User statistics
CREATE VIEW v_user_stats AS
SELECT 
    u.user_id,
    u.username,
    COUNT(DISTINCT r.recipe_id) AS recipes_created,
    COUNT(DISTINCT f.favorite_id) AS favorites_count,
    COUNT(DISTINCT rv.review_id) AS reviews_given
FROM users u
LEFT JOIN recipes r ON u.user_id = r.author_id
LEFT JOIN favorites f ON u.user_id = f.user_id
LEFT JOIN reviews rv ON u.user_id = rv.user_id
GROUP BY u.user_id, u.username;

-- ============================================================================
-- STORED PROCEDURES
-- ============================================================================

DELIMITER //

-- Procedure: Get recipe recommendations based on ingredients
CREATE PROCEDURE sp_get_recipe_recommendations(
    IN p_ingredient_ids TEXT,  -- Comma-separated ingredient IDs
    IN p_limit INT
)
BEGIN
    SET @sql = CONCAT('
        SELECT 
            r.recipe_id,
            r.title,
            r.slug,
            r.description,
            r.image_url,
            r.prep_time_minutes,
            r.cook_time_minutes,
            r.difficulty,
            c.name AS category_name,
            COUNT(DISTINCT ri.ingredient_id) AS matched_ingredients,
            (SELECT COUNT(*) FROM recipe_ingredients WHERE recipe_id = r.recipe_id) AS total_ingredients,
            ROUND(COUNT(DISTINCT ri.ingredient_id) * 100.0 / 
                (SELECT COUNT(*) FROM recipe_ingredients WHERE recipe_id = r.recipe_id), 2) AS match_percentage,
            COALESCE(AVG(rv.rating), 0) AS avg_rating,
            r.view_count
        FROM recipes r
        JOIN categories c ON r.category_id = c.category_id
        JOIN recipe_ingredients ri ON r.recipe_id = ri.recipe_id
        LEFT JOIN reviews rv ON r.recipe_id = rv.recipe_id
        WHERE ri.ingredient_id IN (', p_ingredient_ids, ')
        AND r.status = ''PUBLISHED''
        GROUP BY r.recipe_id
        ORDER BY matched_ingredients DESC, match_percentage DESC, avg_rating DESC, r.view_count DESC
        LIMIT ', p_limit
    );
    
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END //

-- Procedure: Increment recipe view count
CREATE PROCEDURE sp_increment_view_count(
    IN p_recipe_id INT,
    IN p_user_id INT,
    IN p_session_id VARCHAR(128),
    IN p_ip_address VARCHAR(45)
)
BEGIN
    -- Insert view record
    INSERT INTO recipe_views (recipe_id, user_id, session_id, ip_address)
    VALUES (p_recipe_id, p_user_id, p_session_id, p_ip_address);
    
    -- Update recipe view count
    UPDATE recipes SET view_count = view_count + 1 WHERE recipe_id = p_recipe_id;
END //

-- Procedure: Toggle favorite
CREATE PROCEDURE sp_toggle_favorite(
    IN p_user_id INT,
    IN p_recipe_id INT,
    OUT p_is_favorite BOOLEAN
)
BEGIN
    DECLARE v_exists INT DEFAULT 0;
    
    SELECT COUNT(*) INTO v_exists 
    FROM favorites 
    WHERE user_id = p_user_id AND recipe_id = p_recipe_id;
    
    IF v_exists > 0 THEN
        DELETE FROM favorites WHERE user_id = p_user_id AND recipe_id = p_recipe_id;
        SET p_is_favorite = FALSE;
    ELSE
        INSERT INTO favorites (user_id, recipe_id) VALUES (p_user_id, p_recipe_id);
        SET p_is_favorite = TRUE;
    END IF;
END //

DELIMITER ;

-- ============================================================================
-- TRIGGERS
-- ============================================================================

DELIMITER //

-- Trigger: Generate slug before insert
CREATE TRIGGER tr_recipe_before_insert
BEFORE INSERT ON recipes
FOR EACH ROW
BEGIN
    IF NEW.slug IS NULL OR NEW.slug = '' THEN
        SET NEW.slug = LOWER(REPLACE(REPLACE(REPLACE(NEW.title, ' ', '-'), '''', ''), '"', ''));
    END IF;
END //

-- Trigger: Update recipe timestamp on review
CREATE TRIGGER tr_review_after_insert
AFTER INSERT ON reviews
FOR EACH ROW
BEGIN
    UPDATE recipes SET updated_at = CURRENT_TIMESTAMP WHERE recipe_id = NEW.recipe_id;
END //

DELIMITER ;

-- ============================================================================
-- INDEXES FOR PERFORMANCE
-- ============================================================================

-- Composite index for ingredient search
CREATE INDEX idx_ri_ingredient_recipe ON recipe_ingredients(ingredient_id, recipe_id);

-- Index for date-based queries
CREATE INDEX idx_recipe_created ON recipes(created_at DESC);
CREATE INDEX idx_review_created ON reviews(created_at DESC);

-- ============================================================================
-- END OF SCHEMA
-- ============================================================================
