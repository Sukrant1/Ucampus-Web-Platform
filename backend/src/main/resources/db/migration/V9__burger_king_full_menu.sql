-- Replace Burger King placeholder menu with full 30-item menu from screenshots
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'BURGER_KING';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'BURGER_KING';

INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'New BK Deluxe', '7 layers of taste on premium glaze bun', 1, TRUE FROM canteens WHERE code = 'BURGER_KING'
UNION ALL
SELECT id, 'Whopper', 'Signature Whoppers & Doomsday Limited Editions', 2, TRUE FROM canteens WHERE code = 'BURGER_KING'
UNION ALL
SELECT id, 'Super Saver Meals', 'Burgers & tacos paired with fries and fizz', 3, TRUE FROM canteens WHERE code = 'BURGER_KING'
UNION ALL
SELECT id, 'Beverages', 'Chilled sodas, Tropical Fizz & thick shakes', 4, TRUE FROM canteens WHERE code = 'BURGER_KING'
UNION ALL
SELECT id, 'BK Café', 'Signature Arabica coffee & thickshakes', 5, TRUE FROM canteens WHERE code = 'BURGER_KING';

-- 1. New BK Deluxe (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'BK Deluxe Cheese', 'Reg. Size premium glaze bun with 7 layers of taste: Molten Cheese Lava patty, fresh onion, crispy lettuce.', 199.00, '/assets/img/menu/burger-king/bk-deluxe-cheese.jpg', TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'New BK Deluxe' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'BK Deluxe Paneer', 'Reg. Size premium glaze bun with 7 layers of taste: Crunchy Soft Paneer patty, fresh onion, crispy lettuce.', 199.00, '/assets/img/menu/burger-king/bk-deluxe-paneer.jpg', TRUE, TRUE, TRUE, TRUE, 490
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'New BK Deluxe' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'BK Deluxe Chicken', 'Reg. Size premium glaze bun with 7 layers of taste: Smokey Crunchy Chicken patty, fresh onion, crispy lettuce.', 199.00, '/assets/img/menu/burger-king/bk-deluxe-chicken.jpg', FALSE, TRUE, TRUE, FALSE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'New BK Deluxe' WHERE c.code = 'BURGER_KING';

-- 2. Whopper (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Veg Whopper Jr.', 'Crunchy Veg patty with 7 layers of taste, fresh onion, crispy lettuce & sauces.', 99.00, '/assets/img/menu/burger-king/veg-whopper-jr.jpg', TRUE, TRUE, FALSE, FALSE, 260
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Chicken Whopper Jr.', '7 layers of taste: Flame-Grilled Chicken patty, fresh onion, crispy lettuce & smoky sauces.', 139.00, '/assets/img/menu/burger-king/chicken-whopper-jr.jpg', FALSE, TRUE, FALSE, FALSE, 250
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Original Whopper Veg (XL Size Bun)', 'Our Original Whopper with Crunchy Veg Patty, Onions, Tomatoes, Lettuce & Gherkins.', 159.00, '/assets/img/menu/burger-king/original-whopper-veg.jpg', TRUE, TRUE, TRUE, FALSE, 500
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Original Whopper Chicken (XL Size Bun)', 'Our Original Whopper with Flame Grilled Chicken Patty, Onions, Tomatoes, Lettuce & Gherkins.', 179.00, '/assets/img/menu/burger-king/original-whopper-chicken.jpg', FALSE, TRUE, TRUE, FALSE, 290
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Doomsday Whopper Extra Crunchy Veg', 'Crunchy veg patty dunked in spicy garlic sauce served in a black sesame bun.', 199.00, '/assets/img/menu/burger-king/doomsday-whopper-veg.jpg', TRUE, TRUE, FALSE, TRUE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Doomsday Whopper Flame-Grilled Chicken', 'Flame grilled chicken patty dunked in spicy garlic sauce served in a black sesame bun.', 239.00, '/assets/img/menu/burger-king/doomsday-whopper-chicken.jpg', FALSE, TRUE, FALSE, TRUE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whopper' WHERE c.code = 'BURGER_KING';

-- 3. Super Saver Meals (6 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Crunchy Veg Taco + Veggie Strips + Coke', 'Crunchy Veg Taco served with Veggie Strips & Coke.', 159.00, '/assets/img/menu/burger-king/crunchy-veg-taco-meal.jpg', TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crispy Veg Fizz Meal', 'Crispy Veg Burger, served with Fries (Reg) & your choice of BK Fizz.', 179.00, '/assets/img/menu/burger-king/crispy-veg-fizz-meal.jpg', TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crispy Chicken Fizz Meal', 'Crispy Chicken Burger, served with Fries (Reg) & your choice of BK Fizz.', 199.00, '/assets/img/menu/burger-king/crispy-chicken-fizz-meal.jpg', FALSE, TRUE, TRUE, FALSE, 480
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crispy Veg Fizzy Meal', 'Your Favourite Crispy Veg Burger, served with Reg. Fries and Fizzy drink.', 149.00, '/assets/img/menu/burger-king/crispy-veg-fizzy-meal.jpg', TRUE, TRUE, FALSE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crispy Chicken Fizzy Meal', 'Your Favourite Crispy Chicken Burger, served with Reg. Fries and Fizzy drink.', 159.00, '/assets/img/menu/burger-king/crispy-chicken-fizzy-meal.jpg', FALSE, TRUE, FALSE, FALSE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Veg Whopper Jr Peri Peri Fizzy Meal', 'Veg Whopper Deluxe served with Reg. Peri Peri Fries and BK Tropical Fizz.', 198.00, '/assets/img/menu/burger-king/veg-whopper-jr-peri-peri-meal.jpg', TRUE, TRUE, FALSE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Super Saver Meals' WHERE c.code = 'BURGER_KING';

-- 4. Beverages (7 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Coke', 'Chilled Coca-Cola.', 79.00, '/assets/img/menu/burger-king/coke.jpg', TRUE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Berry Blast Thick Shake', 'Rich Creamy Black Currant & Berry Thick Shake.', 149.00, '/assets/img/menu/burger-king/berry-blast-thick-shake.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Coca Cola Medium', 'Cola (190.1 Kcal).', 99.00, '/assets/img/menu/burger-king/coca-cola-medium.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Tropical Fizz', 'A refreshing fizzy drink with pineapple and lemon flavours.', 129.00, '/assets/img/menu/burger-king/tropical-fizz.jpg', TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Sprite Medium', 'Sprite (211.5 Kcal).', 99.00, '/assets/img/menu/burger-king/sprite-medium.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Chocolate Thick Shake', 'Our signature chocolate thick shake (496.08 Kcal).', 199.00, '/assets/img/menu/burger-king/chocolate-thick-shake.jpg', TRUE, TRUE, TRUE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Mango Thick Shake', 'Our signature mango thick shake (496.08 Kcal).', 199.00, '/assets/img/menu/burger-king/mango-thick-shake.jpg', TRUE, TRUE, FALSE, FALSE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'BURGER_KING';

-- 5. BK Café (8 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Iced Americano', 'Our signature Arabica espresso with ice (9.9 Kcal).', 180.00, '/assets/img/menu/burger-king/iced-americano.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Americano (Small)', 'Our signature BK Café Coffee with Hot Water (11 Kcal).', 159.00, '/assets/img/menu/burger-king/americano-small.jpg', TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Cappuccino (Small)', 'Our signature BK Café Coffee with steamed milk & milk froth (101 Kcal).', 159.00, '/assets/img/menu/burger-king/cappuccino-small.jpg', TRUE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Americano (Regular)', 'Our signature BK Café Coffee with Hot Water (14.7 Kcal).', 189.00, '/assets/img/menu/burger-king/americano-regular.jpg', TRUE, TRUE, FALSE, FALSE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Cappuccino (Regular)', 'Espresso with steamed milk & milk froth (138.9 Kcal).', 189.00, '/assets/img/menu/burger-king/cappuccino-regular.jpg', TRUE, TRUE, TRUE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Chocolate Thickshake (BK Café)', 'Rich Creamy Chocolate Thick shake (496.1 Kcal).', 199.00, '/assets/img/menu/burger-king/bk-cafe-chocolate-thickshake.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Mango Thickshake (BK Café)', 'Rich Creamy Mango Thick shake (393.3 Kcal).', 199.00, '/assets/img/menu/burger-king/bk-cafe-mango-thickshake.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Berry Blast Thickshake (BK Café)', 'Rich Creamy Black Currant Thick shake (474 Kcal).', 199.00, '/assets/img/menu/burger-king/bk-cafe-berry-blast-thickshake.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'BK Café' WHERE c.code = 'BURGER_KING';
