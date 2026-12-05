-- Remove Amul Dairy, Sher-E-Punjab, The Belgian Waffle Co., and Chai Churi completely
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code IN ('AMUL_DAIRY', 'SHER_E_PUNJAB', 'BELGIAN_WAFFLE', 'CHAI_CHURI');

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code IN ('AMUL_DAIRY', 'SHER_E_PUNJAB', 'BELGIAN_WAFFLE', 'CHAI_CHURI');

DELETE FROM canteens
WHERE code IN ('AMUL_DAIRY', 'SHER_E_PUNJAB', 'BELGIAN_WAFFLE', 'CHAI_CHURI');
