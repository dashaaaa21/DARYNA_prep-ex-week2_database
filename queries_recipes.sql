SELECT recipes.name
FROM recipes
         JOIN recipe_categories
              ON recipes.id = recipe_categories.recipe_id
         JOIN categories
              ON recipe_categories.category_id = categories.id
         JOIN recipe_ingredients
              ON recipes.id = recipe_ingredients.recipe_id
         JOIN ingredients
              ON recipe_ingredients.ingredient_id = ingredients.id
WHERE categories.name = 'Vegetarian'
  AND ingredients.name = 'Potato';


SELECT DISTINCT recipes.name
FROM recipes
         JOIN recipe_categories
              ON recipes.id = recipe_categories.recipe_id
         JOIN categories
              ON recipe_categories.category_id = categories.id
         JOIN recipe_categories
    AS recipe_categories2
              ON recipes.id = recipe_categories2.recipe_id
         JOIN categories
    AS categories2
              ON recipe_categories2.category_id = categories2.id
WHERE categories.name = 'Cake'
  AND categories2.name = 'No-Bake';


SELECT DISTINCT recipes.name
FROM recipes
         JOIN recipe_categories
              ON recipes.id = recipe_categories.recipe_id
         JOIN categories
              ON recipe_categories.category_id = categories.id
         JOIN recipe_categories
    AS recipe_categories2
              ON recipes.id = recipe_categories2.recipe_id
         JOIN categories
    AS categories2
              ON recipe_categories2.category_id = categories2.id
WHERE categories.name = 'Vegan'
  AND categories2.name = 'Japanese';

