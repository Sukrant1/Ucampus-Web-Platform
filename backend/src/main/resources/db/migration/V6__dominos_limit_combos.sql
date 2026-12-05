-- Keep only 5 items in Domino's Big Big Pizza & Combos category
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
JOIN categories cat ON mi.category_id = cat.id
WHERE c.code = 'DOMINOS'
  AND cat.name = 'Big Big Pizza & Combos'
  AND mi.name NOT IN (
      'Big Big 6in1 Pizza - Veg',
      'Big Big 6in1 Pizza - Non Veg',
      'Garlic Breadsticks + Beverage',
      'Meal for 2: Veg Paradise & Farmhouse',
      'Meal for 2: Pepper BBQ Chicken & Spiced Double Chicken'
  );
