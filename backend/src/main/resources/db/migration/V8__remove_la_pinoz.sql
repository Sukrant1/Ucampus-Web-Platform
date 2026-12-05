-- Remove La Pino'z Pizza outlet, categories, and menu items completely
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'LA_PINOZ';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'LA_PINOZ';

DELETE FROM canteens WHERE code = 'LA_PINOZ';
