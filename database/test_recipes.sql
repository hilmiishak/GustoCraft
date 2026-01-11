-- Test Recipes for Gustocraft Hybrid System Demo
-- These recipes will match common ingredient searches

USE gustocraft;

-- Recipe 1: Simple Pasta with Garlic and Tomato
INSERT INTO recipes (
    title, slug, description, instructions, category_id, author_id,
    prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine,
    calories_per_serving, is_vegetarian, status
) VALUES (
    'Simple Garlic Tomato Pasta',
    'simple-garlic-tomato-pasta',
    'A quick and delicious pasta dish with fresh tomatoes and garlic. Perfect for busy weeknights!',
    '1. Boil pasta according to package directions\n2. Heat olive oil in a pan\n3. Sauté minced garlic until fragrant\n4. Add diced tomatoes and cook for 5 minutes\n5. Toss with cooked pasta\n6. Season with salt, pepper, and fresh basil',
    1, -- Main Dishes category
    1, -- Admin user
    10, 15, 4, 'Easy', 'Italian',
    350, 1, 'PUBLISHED'
);

SET @recipe1_id = LAST_INSERT_ID();

-- Add ingredients for Recipe 1 (get ingredient IDs)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe1_id, ingredient_id, '200', 'g' FROM ingredients WHERE LOWER(name) = 'pasta' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe1_id, ingredient_id, '3', 'cloves' FROM ingredients WHERE LOWER(name) = 'garlic' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe1_id, ingredient_id, '4', 'medium' FROM ingredients WHERE LOWER(name) = 'tomato' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe1_id, ingredient_id, '2', 'tbsp' FROM ingredients WHERE LOWER(name) = 'olive oil' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe1_id, ingredient_id, '1', 'tsp' FROM ingredients WHERE LOWER(name) = 'salt' LIMIT 1;

-- Recipe 2: Spaghetti Aglio e Olio
INSERT INTO recipes (
    title, slug, description, instructions, category_id, author_id,
    prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine,
    calories_per_serving, is_vegetarian, status
) VALUES (
    'Spaghetti Aglio e Olio',
    'spaghetti-aglio-e-olio',
    'Classic Italian pasta with garlic, olive oil, and chili flakes. Simple yet incredibly flavorful!',
    '1. Cook spaghetti in salted boiling water\n2. Heat olive oil in large pan\n3. Add sliced garlic and red pepper flakes\n4. Toss drained pasta in the garlic oil\n5. Add pasta water if needed\n6. Garnish with parsley and parmesan',
    1, -- Main Dishes
    1,
    5, 12, 2, 'Easy', 'Italian',
    420, 1, 'PUBLISHED'
);

SET @recipe2_id = LAST_INSERT_ID();

-- Add ingredients for Recipe 2
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe2_id, ingredient_id, '250', 'g' FROM ingredients WHERE LOWER(name) = 'pasta' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe2_id, ingredient_id, '6', 'cloves' FROM ingredients WHERE LOWER(name) = 'garlic' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe2_id, ingredient_id, '4', 'tbsp' FROM ingredients WHERE LOWER(name) = 'olive oil' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe2_id, ingredient_id, '1', 'tsp' FROM ingredients WHERE LOWER(name) LIKE '%chili%' OR LOWER(name) LIKE '%pepper%' LIMIT 1;

-- Recipe 3: Tomato Basil Pasta
INSERT INTO recipes (
    title, slug, description, instructions, category_id, author_id,
    prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine,
    calories_per_serving, is_vegetarian, status
) VALUES (
    'Fresh Tomato Basil Pasta',
    'fresh-tomato-basil-pasta',
    'Light and fresh pasta with cherry tomatoes and basil. A taste of summer!',
    '1. Cook pasta until al dente\n2. Heat olive oil in pan\n3. Add halved cherry tomatoes\n4. Cook until tomatoes start to burst\n5. Add garlic and cook 1 minute\n6. Toss with pasta and fresh basil\n7. Top with parmesan',
    1,
    1,
    8, 15, 4, 'Easy', 'Italian',
    380, 1, 'PUBLISHED'
);

SET @recipe3_id = LAST_INSERT_ID();

-- Add ingredients for Recipe 3
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe3_id, ingredient_id, '300', 'g' FROM ingredients WHERE LOWER(name) = 'pasta' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe3_id, ingredient_id, '500', 'g' FROM ingredients WHERE LOWER(name) LIKE '%tomato%' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe3_id, ingredient_id, '3', 'cloves' FROM ingredients WHERE LOWER(name) = 'garlic' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe3_id, ingredient_id, '3', 'tbsp' FROM ingredients WHERE LOWER(name) = 'olive oil' LIMIT 1;

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit)
SELECT @recipe3_id, ingredient_id, '10', 'leaves' FROM ingredients WHERE LOWER(name) = 'basil' LIMIT 1;

-- Add some fake views to test scoring algorithm (ratings come from reviews)
UPDATE recipes SET view_count = 1200 WHERE recipe_id = @recipe1_id;
UPDATE recipes SET view_count = 3500 WHERE recipe_id = @recipe2_id;
UPDATE recipes SET view_count = 850 WHERE recipe_id = @recipe3_id;

-- Add a review for testing
INSERT INTO reviews (recipe_id, user_id, rating, comment)
VALUES (@recipe1_id, 1, 5, 'Delicious and so easy to make!');

INSERT INTO reviews (recipe_id, user_id, rating, comment)
VALUES (@recipe2_id, 1, 5, 'Best pasta I have ever made!');

COMMIT;

SELECT 'Successfully added 3 test recipes!' as status;
SELECT COUNT(*) as total_recipes FROM recipes WHERE status = 'PUBLISHED';
