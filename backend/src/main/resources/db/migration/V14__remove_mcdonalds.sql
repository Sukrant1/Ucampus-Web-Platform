-- Remove McDonald's outlet, categories, and menu items completely
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'MCDONALDS';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'MCDONALDS';

DELETE FROM canteens WHERE code = 'MCDONALDS';
