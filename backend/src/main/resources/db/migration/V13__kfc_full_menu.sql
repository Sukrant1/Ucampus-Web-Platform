-- Replace KFC placeholder menu with full 35-item menu from screenshots
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'KFC';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'KFC';

INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Korean Dunked Range', 'Crispy chicken dunked in fiery Korean sauce', 1, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Chicken Buckets', 'Signature Hot & Crispy & Peri Peri buckets', 2, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Gold Edition', 'Limited Gold Edition Zingers, strips & meals', 3, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Burgers & Combos', 'Krispers, Tandoori Zingers & double combos', 4, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Box Meals', 'Complete KFC box meals with fries, chicken & Pepsi', 5, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Desserts & Beverages', 'Cakes, cold coffee, Krushers & soft drinks', 6, TRUE FROM canteens WHERE code = 'KFC';

-- 1. Korean Dunked Range (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Korean Dunked Zinger', 'Crispy Zinger fillet dunked in bold Korean glaze.', 249.00, '/assets/img/menu/kfc/korean-dunked-zinger.jpg', FALSE, TRUE, TRUE, TRUE, 500
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Korean Dunked 1 HC', '1 Pc Hot & Crispy chicken dunked in Korean sauce.', 149.00, '/assets/img/menu/kfc/korean-dunked-1-hc.jpg', FALSE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Korean Dunked 3Pc Strips', '3 Pc boneless chicken strips dunked in Korean sauce.', 189.00, '/assets/img/menu/kfc/korean-dunked-3pc-strips.jpg', FALSE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Korean Dunked 2 HC', '2 Pc Hot & Crispy chicken dunked in Korean sauce.', 249.00, '/assets/img/menu/kfc/korean-dunked-2-hc.jpg', FALSE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Korean Dunked 2Pc Drums', '2 Pc chicken drumsticks dunked in Korean sauce.', 249.00, '/assets/img/menu/kfc/korean-dunked-2pc-drums.jpg', FALSE, TRUE, FALSE, FALSE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Korean Dunked 2Pc Hot Wings', '2 Pc spicy hot wings dunked in Korean sauce.', 89.00, '/assets/img/menu/kfc/korean-dunked-2pc-hot-wings.jpg', FALSE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Korean Dunked Range' WHERE c.code = 'KFC';

-- 2. Chicken Buckets (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Ultimate Savings Bucket', 'Signature chicken bucket with wings, strips, dips & 2 Pepsi.', 659.00, '/assets/img/menu/kfc/ultimate-savings-bucket.jpg', FALSE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, '8 Pc Hot & Crispy Bucket', '8 pieces of KFC signature Hot & Crispy chicken.', 649.00, '/assets/img/menu/kfc/8-pc-hot-crispy-bucket.jpg', FALSE, TRUE, TRUE, FALSE, 490
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Big 8 Bucket', '4 Pc Hot & Crispy + 4 Pc Peri Peri Leg Pieces.', 599.00, '/assets/img/menu/kfc/big-8-bucket.jpg', FALSE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'All In One Bucket', 'Hot & Crispy, wings, strips, dips & 2 Pepsi.', 519.00, '/assets/img/menu/kfc/all-in-one-bucket.jpg', FALSE, TRUE, FALSE, FALSE, 225
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, '10Pc Dips Bucket', '10 Pc boneless strips served with signature dips.', 469.00, '/assets/img/menu/kfc/10pc-dips-bucket.jpg', FALSE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, '5 Peri Peri Leg Piece Bucket', '5 spicy Peri Peri chicken leg pieces.', 459.00, '/assets/img/menu/kfc/5-peri-peri-leg-piece-bucket.jpg', FALSE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken Buckets' WHERE c.code = 'KFC';

-- 3. Gold Edition (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Gold Zinger and Popcorn Meal', 'Gold Edition Chicken Zinger with Chicken Popcorn, Fries & Pepsi.', 329.00, '/assets/img/menu/kfc/gold-zinger-popcorn-meal.jpg', FALSE, TRUE, TRUE, TRUE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Gold Edition - Chicken Zinger, Fries & Pepsi Meal', 'Gold Edition Chicken Zinger served with Fries & Pepsi.', 348.00, '/assets/img/menu/kfc/gold-chicken-zinger-meal.jpg', FALSE, TRUE, FALSE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Gold Edition - Chicken Zinger', 'Crispy Chicken Zinger topped with rich golden cheese sauce.', 259.00, '/assets/img/menu/kfc/gold-chicken-zinger.jpg', FALSE, TRUE, FALSE, FALSE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Gold Edition - Veg Zinger, Fries & Pepsi Meal', 'Gold Edition Veg Zinger served with Fries & Pepsi.', 308.00, '/assets/img/menu/kfc/gold-veg-zinger-meal.jpg', TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Gold Edition - Veg Zinger', 'Crispy Veg Zinger topped with rich golden cheese sauce.', 209.00, '/assets/img/menu/kfc/gold-veg-zinger.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Gold Edition - 3Pc Boneless Strips', '3 Pc crispy boneless strips drizzled with golden cheese sauce.', 209.00, '/assets/img/menu/kfc/gold-3pc-boneless-strips.jpg', FALSE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Gold Edition' WHERE c.code = 'KFC';

-- 4. Burgers & Combos (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, '2 Chicken Krisper Burgers', 'Duo of crispy Chicken Krisper burgers.', 228.57, '/assets/img/menu/kfc/2-chicken-krisper-burgers.jpg', FALSE, TRUE, FALSE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, '2 Veg Krisper Burgers', 'Duo of crispy Veg Krisper burgers.', 158.09, '/assets/img/menu/kfc/2-veg-krisper-burgers.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Chicken & Krispers Combo', '2 Chicken Krispers, Hot & Crispy chicken, dips & Pepsi.', 519.05, '/assets/img/menu/kfc/chicken-krispers-combo.jpg', FALSE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Tandoori Zinger Burger', 'Crunchy chicken fillet with smoky tandoori mayo.', 199.05, '/assets/img/menu/kfc/tandoori-zinger-burger.jpg', FALSE, TRUE, TRUE, FALSE, 250
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Tandoori Zinger Box', 'Tandoori Zinger Burger with Hot & Crispy chicken & Pepsi.', 313.33, '/assets/img/menu/kfc/tandoori-zinger-box.jpg', FALSE, TRUE, FALSE, FALSE, 205
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Mixed Zinger Doubles', '1 Classic Chicken Zinger + 1 Tandoori Zinger.', 348.57, '/assets/img/menu/kfc/mixed-zinger-doubles.jpg', FALSE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Combos' WHERE c.code = 'KFC';

-- 5. Box Meals (5 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Tandoori Zinger Box Meal', 'Tandoori Zinger, Hot & Crispy piece, Fries & Pepsi.', 319.00, '/assets/img/menu/kfc/tandoori-zinger-box-meal.jpg', FALSE, TRUE, TRUE, FALSE, 260
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Box Meals' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Classic Zinger Box Meal', 'Classic Chicken Zinger, Hot & Crispy piece, Fries & Pepsi.', 299.00, '/assets/img/menu/kfc/classic-zinger-box-meal.jpg', FALSE, TRUE, TRUE, FALSE, 480
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Box Meals' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Popcorn Rice Box Meal', 'Chicken Popcorn Rice Bowl with Hot & Crispy piece & Pepsi.', 289.00, '/assets/img/menu/kfc/popcorn-rice-box-meal.jpg', FALSE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Box Meals' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Veg Rice Box Meal', 'Veg Rice Bowl with Veg Patty & Pepsi.', 269.00, '/assets/img/menu/kfc/veg-rice-box-meal.jpg', TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Box Meals' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'All Chicken Box', 'Hot & Crispy chicken, strips, wings & Pepsi.', 179.00, '/assets/img/menu/kfc/all-chicken-box.jpg', FALSE, TRUE, FALSE, FALSE, 235
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Box Meals' WHERE c.code = 'KFC';

-- 6. Desserts & Beverages (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'KFC X Snickers Choco Mousse Cake', 'Rich chocolate mousse layered with Snickers caramel & peanuts.', 129.00, '/assets/img/menu/kfc/kfc-snickers-choco-mousse-cake.jpg', TRUE, TRUE, FALSE, TRUE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Choco Lava Cake', 'Warm chocolate cake with molten chocolate center.', 99.00, '/assets/img/menu/kfc/choco-lava-cake.jpg', TRUE, TRUE, FALSE, FALSE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Iced Cappuccino', 'Chilled espresso with creamy milk.', 149.00, '/assets/img/menu/kfc/iced-cappuccino.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Mountain Dew', 'Chilled citrus soda.', 69.00, '/assets/img/menu/kfc/mountain-dew.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Iced Americano', 'Chilled black espresso over ice.', 129.00, '/assets/img/menu/kfc/iced-americano.jpg', TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Mojito', 'Refreshing lemon-mint Krushers cooler.', 69.00, '/assets/img/menu/kfc/mojito.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Desserts & Beverages' WHERE c.code = 'KFC';
