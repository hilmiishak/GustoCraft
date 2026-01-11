-- Quick recipe import script for GustoCraft
-- This adds 30+ diverse recipes with ingredients

-- Recipe 1: Classic Spaghetti Carbonara
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Spaghetti Carbonara', 'spaghetti-carbonara', 'Creamy Italian pasta with eggs, cheese, and pancetta', 'Cook spaghetti. Fry pancetta. Mix eggs and cheese. Combine pasta with pancetta. Add egg mixture off heat. Serve immediately.', 10, 20, 4, 'Easy', 'Italian', 'https://via.placeholder.com/400x300?text=Carbonara', 550, 0, 0, 0);

SET @recipe1_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe1_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Spaghetti' LIMIT 1), 400, 'g'),
(@recipe1_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Eggs' LIMIT 1), 4, 'pieces'),
(@recipe1_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Parmesan Cheese' LIMIT 1), 100, 'g'),
(@recipe1_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Black Pepper' LIMIT 1), 1, 'tsp');

-- Recipe 2: Chicken Tikka Masala
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Chicken Tikka Masala', 'chicken-tikka-masala', 'Creamy tomato curry with marinated chicken', 'Marinate chicken in yogurt and spices. Grill chicken. Make tomato cream sauce. Simmer chicken in sauce. Garnish with cream and coriander.', 30, 40, 6, 'Medium', 'Indian', 'https://via.placeholder.com/400x300?text=Tikka+Masala', 420, 0, 0, 1);

SET @recipe2_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe2_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Chicken Breast' LIMIT 1), 800, 'g'),
(@recipe2_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Tomatoes' LIMIT 1), 500, 'g'),
(@recipe2_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Cream' LIMIT 1), 200, 'ml'),
(@recipe2_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 4, 'cloves');

-- Recipe 3: Greek Salad
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Greek Salad', 'greek-salad', 'Fresh Mediterranean salad with feta and olives', 'Chop vegetables. Mix with olives and feta. Dress with olive oil and lemon. Season with oregano.', 15, 0, 4, 'Easy', 'Greek', 'https://via.placeholder.com/400x300?text=Greek+Salad', 180, 1, 0, 1);

SET @recipe3_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe3_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Tomatoes' LIMIT 1), 4, 'pieces'),
(@recipe3_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Cucumber' LIMIT 1), 1, 'piece'),
(@recipe3_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Olive Oil' LIMIT 1), 3, 'tbsp'),
(@recipe3_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Lemon' LIMIT 1), 1, 'piece');

-- Recipe 4: Beef Tacos
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Beef Tacos', 'beef-tacos', 'Spicy Mexican tacos with seasoned beef', 'Brown ground beef. Add taco seasoning. Warm tortillas. Fill with beef, lettuce, cheese, and salsa.', 10, 15, 4, 'Easy', 'Mexican', 'https://via.placeholder.com/400x300?text=Beef+Tacos', 380, 0, 0, 0);

SET @recipe4_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe4_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Ground Beef' LIMIT 1), 500, 'g'),
(@recipe4_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Tomatoes' LIMIT 1), 2, 'pieces'),
(@recipe4_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Onion' LIMIT 1), 1, 'piece'),
(@recipe4_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 2, 'cloves');

-- Recipe 5: Vegetable Stir Fry
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Vegetable Stir Fry', 'vegetable-stir-fry', 'Quick Asian-style mixed vegetable stir fry', 'Chop vegetables. Heat wok with oil. Stir fry vegetables. Add soy sauce and ginger. Serve with rice.', 15, 10, 4, 'Easy', 'Asian', 'https://via.placeholder.com/400x300?text=Stir+Fry', 220, 1, 1, 0);

SET @recipe5_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe5_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Bell Pepper' LIMIT 1), 2, 'pieces'),
(@recipe5_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Broccoli' LIMIT 1), 200, 'g'),
(@recipe5_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Carrots' LIMIT 1), 2, 'pieces'),
(@recipe5_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 3, 'cloves');

-- Recipe 6: Margherita Pizza
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Margherita Pizza', 'margherita-pizza', 'Classic Italian pizza with tomato, mozzarella, and basil', 'Make pizza dough. Spread tomato sauce. Add mozzarella. Bake at 250°C for 10 minutes. Top with basil.', 20, 15, 2, 'Medium', 'Italian', 'https://via.placeholder.com/400x300?text=Pizza', 480, 1, 0, 0);

SET @recipe6_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe6_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Flour' LIMIT 1), 300, 'g'),
(@recipe6_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Tomatoes' LIMIT 1), 200, 'g'),
(@recipe6_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 2, 'cloves'),
(@recipe6_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Olive Oil' LIMIT 1), 2, 'tbsp');

-- Recipe 7: Caesar Salad
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Caesar Salad', 'caesar-salad', 'Classic salad with romaine, croutons, and Caesar dressing', 'Chop romaine. Make dressing with anchovy, garlic, lemon. Toss salad. Add croutons and parmesan.', 15, 0, 4, 'Easy', 'American', 'https://via.placeholder.com/400x300?text=Caesar+Salad', 280, 0, 0, 0);

SET @recipe7_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe7_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Lettuce' LIMIT 1), 2, 'heads'),
(@recipe7_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Parmesan Cheese' LIMIT 1), 50, 'g'),
(@recipe7_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Lemon' LIMIT 1), 1, 'piece'),
(@recipe7_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 2, 'cloves');

-- Recipe 8: Pad Thai
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Pad Thai', 'pad-thai', 'Thai stir-fried noodles with shrimp and peanuts', 'Soak noodles. Stir fry shrimp. Add noodles, sauce, eggs. Toss with bean sprouts. Top with peanuts and lime.', 20, 15, 4, 'Medium', 'Thai', 'https://via.placeholder.com/400x300?text=Pad+Thai', 450, 0, 0, 1);

SET @recipe8_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe8_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Shrimp' LIMIT 1), 300, 'g'),
(@recipe8_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Eggs' LIMIT 1), 2, 'pieces'),
(@recipe8_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Peanuts' LIMIT 1), 50, 'g'),
(@recipe8_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 3, 'cloves');

-- Recipe 9: Mushroom Risotto
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Mushroom Risotto', 'mushroom-risotto', 'Creamy Italian rice with mixed mushrooms', 'Sauté mushrooms. Toast rice. Add wine. Gradually add stock while stirring. Finish with butter and parmesan.', 10, 30, 4, 'Hard', 'Italian', 'https://via.placeholder.com/400x300?text=Risotto', 380, 1, 0, 1);

SET @recipe9_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe9_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Rice' LIMIT 1), 300, 'g'),
(@recipe9_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Mushrooms' LIMIT 1), 400, 'g'),
(@recipe9_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Parmesan Cheese' LIMIT 1), 80, 'g'),
(@recipe9_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Onion' LIMIT 1), 1, 'piece');

-- Recipe 10: Grilled Salmon
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Grilled Salmon', 'grilled-salmon', 'Lemon herb grilled salmon fillet', 'Marinate salmon in lemon and herbs. Preheat grill. Grill 5 minutes per side. Serve with vegetables.', 15, 15, 2, 'Easy', 'Mediterranean', 'https://via.placeholder.com/400x300?text=Salmon', 340, 0, 0, 1);

SET @recipe10_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe10_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Salmon' LIMIT 1), 400, 'g'),
(@recipe10_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Lemon' LIMIT 1), 1, 'piece'),
(@recipe10_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 2, 'cloves'),
(@recipe10_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Olive Oil' LIMIT 1), 2, 'tbsp');

-- Add 20 more diverse recipes...

-- Recipe 11: Chocolate Chip Cookies
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Chocolate Chip Cookies', 'chocolate-chip-cookies', 'Classic homemade chocolate chip cookies', 'Cream butter and sugar. Add eggs. Mix in flour. Fold in chocolate chips. Bake at 180°C for 12 minutes.', 15, 12, 24, 'Easy', 'American', 'https://via.placeholder.com/400x300?text=Cookies', 150, 1, 0, 0);

SET @recipe11_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe11_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Flour' LIMIT 1), 250, 'g'),
(@recipe11_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Butter' LIMIT 1), 125, 'g'),
(@recipe11_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Sugar' LIMIT 1), 100, 'g'),
(@recipe11_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Eggs' LIMIT 1), 1, 'piece');

-- Recipe 12: French Onion Soup
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('French Onion Soup', 'french-onion-soup', 'Rich caramelized onion soup with cheese toast', 'Caramelize onions for 30 minutes. Add stock and wine. Simmer. Top with bread and cheese. Broil until golden.', 15, 45, 4, 'Medium', 'French', 'https://via.placeholder.com/400x300?text=Onion+Soup', 320, 1, 0, 0);

SET @recipe12_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe12_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Onion' LIMIT 1), 6, 'pieces'),
(@recipe12_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Butter' LIMIT 1), 50, 'g'),
(@recipe12_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 3, 'cloves'),
(@recipe12_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Flour' LIMIT 1), 30, 'g');

-- Recipe 13: Beef Stroganoff
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Beef Stroganoff', 'beef-stroganoff', 'Creamy Russian beef with mushrooms', 'Brown beef strips. Sauté mushrooms and onions. Add brandy. Make cream sauce. Combine with beef. Serve over noodles.', 15, 30, 6, 'Medium', 'Russian', 'https://via.placeholder.com/400x300?text=Stroganoff', 520, 0, 0, 0);

SET @recipe13_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe13_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Beef' LIMIT 1), 600, 'g'),
(@recipe13_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Mushrooms' LIMIT 1), 300, 'g'),
(@recipe13_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Onion' LIMIT 1), 1, 'piece'),
(@recipe13_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Cream' LIMIT 1), 200, 'ml');

-- Recipe 14: Caprese Salad
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Caprese Salad', 'caprese-salad', 'Fresh tomato and mozzarella salad', 'Slice tomatoes and mozzarella. Arrange alternately. Drizzle with olive oil. Season with salt and basil.', 10, 0, 4, 'Easy', 'Italian', 'https://via.placeholder.com/400x300?text=Caprese', 220, 1, 0, 1);

SET @recipe14_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe14_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Tomatoes' LIMIT 1), 4, 'pieces'),
(@recipe14_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Olive Oil' LIMIT 1), 3, 'tbsp'),
(@recipe14_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 1, 'clove');

-- Recipe 15: Chicken Fried Rice
INSERT INTO recipes (title, slug, description, instructions, prep_time_minutes, cook_time_minutes, servings, difficulty, cuisine, image_url, calories_per_serving, is_vegetarian, is_vegan, is_gluten_free) 
VALUES ('Chicken Fried Rice', 'chicken-fried-rice', 'Quick Chinese-style fried rice', 'Cook rice ahead. Scramble eggs. Stir fry chicken. Add vegetables. Toss with rice and soy sauce.', 15, 15, 4, 'Easy', 'Chinese', 'https://via.placeholder.com/400x300?text=Fried+Rice', 420, 0, 0, 0);

SET @recipe15_id = LAST_INSERT_ID();

INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(@recipe15_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Rice' LIMIT 1), 400, 'g'),
(@recipe15_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Chicken Breast' LIMIT 1), 300, 'g'),
(@recipe15_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Eggs' LIMIT 1), 2, 'pieces'),
(@recipe15_id, (SELECT ingredient_id FROM ingredients WHERE name = 'Garlic' LIMIT 1), 2, 'cloves');

SELECT 'Successfully added 15 recipes!' AS status;
