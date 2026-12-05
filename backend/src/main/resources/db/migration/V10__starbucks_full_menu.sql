-- Replace Starbucks placeholder menu with full 32-item menu from screenshots
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'STARBUCKS';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'STARBUCKS';

INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Espresso', 'Signature Espresso Roast hot & iced beverages', 1, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Frappuccino® Blended Beverages', 'Blended beverages unique to Starbucks', 2, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Tea', 'Exclusive tea & matcha experiences', 3, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Cold Brew', 'Slow-steeped, complex, full-bodied Cold Brew', 4, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Cookies & Desserts', 'Baked goods and sweet offerings', 5, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Sandwiches & Wraps', 'Signature breads with fresh ingredients', 6, TRUE FROM canteens WHERE code = 'STARBUCKS';

-- 1. Espresso (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Hazelnut Oat Iced Shaken Espresso', 'TALL (354 ml) • 120 kcal', 367.50, '/assets/img/menu/starbucks/hazelnut-oat-iced-shaken-espresso.jpg', TRUE, TRUE, TRUE, FALSE, 490
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Brown Sugar Cinnamon Iced Shaken Espresso', 'TALL (354 ml) • 117 kcal', 367.50, '/assets/img/menu/starbucks/brown-sugar-cinnamon-iced-shaken.jpg', TRUE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Honey Almond Flat White', 'SHORT (237 ml) • 89 kcal', 414.75, '/assets/img/menu/starbucks/honey-almond-flat-white.jpg', TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Honey Oat Flat White', 'SHORT (237 ml) • 114 kcal', 414.75, '/assets/img/menu/starbucks/honey-oat-flat-white.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Blonde Almond Latte', 'SHORT (237 ml) • 64 kcal', 409.50, '/assets/img/menu/starbucks/blonde-almond-latte.jpg', TRUE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Blonde Jaggery Oat Latte', 'SHORT (237 ml) • 107 kcal', 409.50, '/assets/img/menu/starbucks/blonde-jaggery-oat-latte.jpg', TRUE, TRUE, FALSE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso' WHERE c.code = 'STARBUCKS';

-- 2. Frappuccino® Blended Beverages (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Toffee Nut Crunch Frappuccino', 'TALL (354 ml) • 358 kcal', 535.50, '/assets/img/menu/starbucks/toffee-nut-crunch-frappuccino.jpg', TRUE, TRUE, TRUE, TRUE, 500
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Tall Caramel Frappuccino', '244 kcal', 472.50, '/assets/img/menu/starbucks/tall-caramel-frappuccino.jpg', TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Choco Kunafa Frappuccino', '466 kcal', 535.50, '/assets/img/menu/starbucks/choco-kunafa-frappuccino.jpg', TRUE, TRUE, FALSE, TRUE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Choco Kunafa Crème Frappuccino', 'TALL (354 ml) • 470 kcal', 535.50, '/assets/img/menu/starbucks/choco-kunafa-creme-frappuccino.jpg', TRUE, TRUE, FALSE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Signature Irish Frappuccino', 'TALL (354 ml) • 722 kcal', 535.50, '/assets/img/menu/starbucks/signature-irish-frappuccino.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Crunchy Red Hat Frappuccino', 'TALL (354 ml) • 552 kcal', 535.50, '/assets/img/menu/starbucks/crunchy-red-hat-frappuccino.jpg', TRUE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccino® Blended Beverages' WHERE c.code = 'STARBUCKS';

-- 3. Tea (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Green Tea Latte', 'SHORT (237 ml) • 171 kcal', 341.25, '/assets/img/menu/starbucks/green-tea-latte.jpg', TRUE, TRUE, FALSE, FALSE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'India Spice Majesty Blend', 'Full Leaf Loose Tea', 504.00, '/assets/img/menu/starbucks/india-spice-majesty-blend.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Iced Shaken Hibiscus & Passionfruit', 'TALL (354 ml) • 74 kcal', 362.25, '/assets/img/menu/starbucks/iced-shaken-hibiscus.jpg', TRUE, TRUE, TRUE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Iced Matcha and Espresso Fusion', 'TALL (354 ml) • 137 kcal', 504.00, '/assets/img/menu/starbucks/iced-matcha-espresso-fusion.jpg', TRUE, TRUE, FALSE, TRUE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Iced Green Tea Latte', 'TALL (354 ml) • 171 kcal', 378.00, '/assets/img/menu/starbucks/iced-green-tea-latte.jpg', TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Iced English Breakfast Black Tea', 'TALL (354 ml) • 0 kcal', 336.00, '/assets/img/menu/starbucks/iced-english-breakfast-tea.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Tea' WHERE c.code = 'STARBUCKS';

-- 4. Cold Brew (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Nitro Cold Brew With Salted Foam', 'SHORT (237 ml) • 237 kcal', 493.50, '/assets/img/menu/starbucks/nitro-cold-brew-salted-foam.jpg', TRUE, TRUE, TRUE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Nitro Cold Brew Iced', 'SHORT (237 ml) • 0 kcal', 451.50, '/assets/img/menu/starbucks/nitro-cold-brew-iced.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Cold Brew with Ginger Ale', 'SHORT (237 ml) • 130 kcal', 388.50, '/assets/img/menu/starbucks/cold-brew-ginger-ale.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Nitro Cold Brew with Ginger Ale', 'SHORT (237 ml) • 130 kcal', 519.75, '/assets/img/menu/starbucks/nitro-cold-brew-ginger-ale.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Cold Brew with Vanilla Sweet Cream', 'SHORT (237 ml) • 54 kcal', 367.50, '/assets/img/menu/starbucks/cold-brew-vanilla-sweet-cream.jpg', TRUE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Vietnamese Cold Brew', 'SHORT (237 ml) • 220 kcal', 388.50, '/assets/img/menu/starbucks/vietnamese-cold-brew.jpg', TRUE, TRUE, FALSE, TRUE, 225
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cold Brew' WHERE c.code = 'STARBUCKS';

-- 5. Cookies & Desserts (4 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Christmas Tree Pastry', 'Per Serve (110 g) • 646 kcal', 346.50, '/assets/img/menu/starbucks/christmas-tree-pastry.jpg', TRUE, TRUE, FALSE, TRUE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cookies & Desserts' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Almond Butterscotch Cookie', 'Per Serve (85 g) • 428 kcal', 320.25, '/assets/img/menu/starbucks/almond-butterscotch-cookie.jpg', TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cookies & Desserts' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Double Chocolate Chip Cookie', 'Per Serve (80 g) • 385 kcal', 309.75, '/assets/img/menu/starbucks/double-chocolate-chip-cookie.jpg', TRUE, TRUE, TRUE, FALSE, 480
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cookies & Desserts' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Blueberry Muffin', 'Per Serve (120 g) • 388 kcal', 341.25, '/assets/img/menu/starbucks/blueberry-muffin.jpg', FALSE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Cookies & Desserts' WHERE c.code = 'STARBUCKS';

-- 6. Sandwiches & Wraps (4 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Green Veggie Proti Wrap', 'Per Serve (170 g) • 617 kcal', 393.75, '/assets/img/menu/starbucks/green-veggie-proti-wrap.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sandwiches & Wraps' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Mediterranean Guacamole Sandwich', 'Per Serve (190 g) • 452 kcal', 441.00, '/assets/img/menu/starbucks/mediterranean-guacamole-sandwich.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sandwiches & Wraps' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Pepperoni Sandwich', 'Per Serve (180 g) • 424 kcal', 409.50, '/assets/img/menu/starbucks/chicken-pepperoni-sandwich.jpg', FALSE, TRUE, TRUE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sandwiches & Wraps' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Chilli Cheese Toast', 'Per Serve (140 g) • 479 kcal', 378.00, '/assets/img/menu/starbucks/chilli-cheese-toast.jpg', TRUE, TRUE, TRUE, FALSE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sandwiches & Wraps' WHERE c.code = 'STARBUCKS';
