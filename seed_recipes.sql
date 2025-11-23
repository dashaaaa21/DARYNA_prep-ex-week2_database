INSERT INTO users (name, email)
VALUES ('Admin User', 'admin@example.com');

INSERT INTO recipes (name, creator_id)
VALUES ('No-Bake Cheesecake', 1),
       ('Roasted Brussels Sprouts', 1),
       ('Mac & Cheese', 1),
       ('Tamagoyaki Japanese Omelette', 1);

INSERT INTO recipe_categories (recipe_id, category_id)
SELECT recipes.id, categories.id
FROM recipes
         JOIN categories ON categories.name IN ('Cake', 'No-Bake', 'Vegetarian')
WHERE recipes.name = 'No-Bake Cheesecake';

INSERT INTO recipe_categories (recipe_id, category_id)
SELECT recipes.id, categories.id
FROM recipes
         JOIN categories ON categories.name IN ('Vegan', 'Gluten-Free')
WHERE recipes.name = 'Roasted Brussels Sprouts';

INSERT INTO recipe_categories (recipe_id, category_id)
SELECT recipes.id, categories.id
FROM recipes
         JOIN categories ON categories.name IN ('Vegetarian')
WHERE recipes.name = 'Mac & Cheese';

INSERT INTO recipe_categories (recipe_id, category_id)
SELECT recipes.id, categories.id
FROM recipes
         JOIN categories ON categories.name IN ('Vegetarian', 'Japanese')
WHERE recipes.name = 'Tamagoyaki Japanese Omelette';

INSERT INTO recipe_steps (recipe_id, step_id, step_order)
SELECT recipes.id, steps.id, ROW_NUMBER() OVER (ORDER BY steps.id)
FROM recipes
         JOIN steps ON steps.id BETWEEN 1 AND 6
WHERE recipes.name = 'No-Bake Cheesecake';

INSERT INTO recipe_steps (recipe_id, step_id, step_order)
SELECT recipes.id, steps.id, ROW_NUMBER() OVER (ORDER BY steps.id)
FROM recipes
         JOIN steps ON steps.id BETWEEN 7 AND 10
WHERE recipes.name = 'Roasted Brussels Sprouts';

INSERT INTO recipe_steps (recipe_id, step_id, step_order)
SELECT recipes.id, steps.id, ROW_NUMBER() OVER (ORDER BY steps.id)
FROM recipes
         JOIN steps ON steps.id BETWEEN 11 AND 17
WHERE recipes.name = 'Mac & Cheese';

INSERT INTO recipe_steps (recipe_id, step_id, step_order)
SELECT recipes.id, steps.id, ROW_NUMBER() OVER (ORDER BY steps.id)
FROM recipes
         JOIN steps ON steps.id BETWEEN 18 AND 26
WHERE recipes.name = 'Tamagoyaki Japanese Omelette';
