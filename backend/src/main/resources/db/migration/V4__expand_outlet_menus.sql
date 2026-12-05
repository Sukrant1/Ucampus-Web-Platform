-- Expand all 10 outlet menus with additional popular items from their Indian web menus

-- 1. Domino's Pizza (+6 items -> 13 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Veg Extravaganza (Medium)', 'Black olives, capsicum, onion, grilled mushroom, corn, tomato & jalapeno', 575.00, TRUE, TRUE, TRUE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Double Cheese Margherita (Medium)', 'Loaded with extra mozzarella cheese', 385.00, TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Pizza Mania Onion (Regular)', 'Crunchy onion on classic pizza mania crust', 69.00, TRUE, TRUE, FALSE, FALSE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Dominator (Medium)', 'Double pepper barbecue chicken, peri-peri chicken & chicken tikka', 599.00, FALSE, TRUE, TRUE, TRUE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Sausage (Medium)', 'American classic herb chicken sausage', 375.00, FALSE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Stuffed Garlic Bread', 'Freshly baked garlic bread stuffed with cheese, corn & jalapenos', 169.00, TRUE, TRUE, TRUE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Desserts' WHERE c.code = 'DOMINOS';

-- 2. La Pino'z Pizza (+6 items -> 12 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Las Vegas Treat Pizza', 'Mushrooms, jalapenos, baby corn, capsicum & red paprika', 295.00, TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Peri Peri Veg Pizza', 'Onion, capsicum, red paprika & peri-peri seasoning', 285.00, TRUE, TRUE, FALSE, TRUE, 135
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Corn & Cheese Pizza', 'Sweet golden corn & liquid mozzarella', 219.00, TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Chicken Tikka Lababdar Pizza', 'Smoky chicken tikka with rich lababdar gravy & onions', 315.00, FALSE, TRUE, TRUE, FALSE, 128
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Cheesy Macaroni Pasta', 'Creamy baked mac & cheese pasta', 239.00, TRUE, TRUE, FALSE, FALSE, 115
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Monster & Sides' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Cheesy Jalapeno Dip', 'Signature creamy jalapeno dip', 35.00, TRUE, TRUE, FALSE, FALSE, 250
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Monster & Sides' WHERE c.code = 'LA_PINOZ';

-- 3. Burger King (+6 items -> 12 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'BK Veggie Burger', 'Herb-crusted veggie patty with crunchy lettuce & creamy sauce', 109.00, TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crispy Chicken Burger', 'Crispy chicken patty with classic mayo & lettuce', 99.00, FALSE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Paneer Royale Burger', 'Thick crispy paneer patty with cheese & spicy royal sauce', 199.00, TRUE, TRUE, TRUE, TRUE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crunchy Chicken Taco', 'Crispy taco filled with spiced chicken & salsa', 90.00, FALSE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Cheesy Fries', 'Crispy fries drizzled with warm cheddar cheese sauce', 129.00, TRUE, TRUE, TRUE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Berry Blast Thick Shake', 'Creamy berry thick shake', 159.00, TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING';

-- 4. Starbucks (+6 items -> 13 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Caffe Latte (Tall)', 'Rich espresso balanced with steamed milk and light foam', 367.00, TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Cold Coffee (Tall)', 'Signature Starbucks iced cold coffee blend', 351.00, TRUE, TRUE, TRUE, FALSE, 205
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Iced Caffe Mocha (Tall)', 'Espresso with bittersweet mocha sauce, milk & ice', 399.00, TRUE, TRUE, FALSE, TRUE, 135
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Caramel Frappuccino (Grande)', 'Caramel syrup blended with coffee, milk & whipped cream', 365.00, TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccinos' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'New York Cheesecake', 'Velvety baked classic cheesecake slice', 315.00, TRUE, TRUE, TRUE, FALSE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Bakery & Sandwiches' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Murgh Makhani Sandwich', 'Spiced chicken makhani filling in toasted artisan bread', 351.00, FALSE, TRUE, FALSE, FALSE, 110
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Bakery & Sandwiches' WHERE c.code = 'STARBUCKS';

-- 5. The Belgian Waffle Co. (+6 items -> 12 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Belgian Chocolate Dark Waffle', 'Crispy waffle with rich melted Belgian dark chocolate', 155.00, TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'KitKat Crunch Waffle', 'White chocolate waffle loaded with crushed KitKat wafers', 165.00, TRUE, TRUE, TRUE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Lotus Biscoff Waffle', 'Caramelized Lotus Biscoff spread & biscuit crumble', 185.00, TRUE, TRUE, TRUE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Coffee Mocha Waffle', 'Espresso-infused chocolate waffle', 150.00, TRUE, TRUE, FALSE, FALSE, 110
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Mini Pancakes (8 Pcs - Nutella)', 'Fluffy bite-sized pancakes drizzled with warm Nutella', 165.00, TRUE, TRUE, TRUE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes & Pancakes' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Oreo Cream Shake', 'Thick vanilla-Oreo milkshake', 160.00, TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes & Pancakes' WHERE c.code = 'BELGIAN_WAFFLE';

-- 6. Chai Churi (+7 items -> 13 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Kesar Pista Chai', 'Royal saffron & pistachio flavored kulhad chai', 65.00, TRUE, TRUE, FALSE, TRUE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Classic Cold Coffee', 'Chilled café-style frothy cold coffee', 120.00, TRUE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Lemon Mint Iced Tea', 'Refreshing citrus & mint cooler', 105.00, TRUE, TRUE, FALSE, FALSE, 135
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Bun Maska', 'Soft toasted bun generously slathered with butter', 55.00, TRUE, TRUE, TRUE, FALSE, 245
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Veg Steamed Momos (6 Pcs)', 'Steamed dumplings served with fiery red chutney', 110.00, TRUE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'White Sauce Penne Pasta', 'Creamy alfredo pasta with sweet corn, olives & herbs', 179.00, TRUE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Veg Hakka Noodles', 'Wok-tossed noodles with crisp vegetables', 149.00, TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI';

-- 7. Sher-E-Punjab (+7 items -> 13 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Kadai Chicken', 'Spicy chicken cooked with bell peppers & freshly ground kadai masala', 280.00, FALSE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Paneer Tikka (6 Pcs)', 'Char-grilled spiced paneer cubes with mint chutney', 230.00, TRUE, TRUE, TRUE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Chole Bhature', 'Spicy Amritsari chole served with 2 fluffy bhaturas', 140.00, TRUE, TRUE, TRUE, TRUE, 260
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Chicken Dum Biryani', 'Fragrant basmati rice layered with spiced chicken & raita', 250.00, FALSE, TRUE, TRUE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Butter Garlic Naan', 'Tandoori naan brushed with roasted garlic butter', 55.00, TRUE, TRUE, FALSE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Breads & Lassi' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Tandoori Butter Roti', 'Whole wheat tandoori flatbread with butter', 30.00, TRUE, TRUE, FALSE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Breads & Lassi' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Jeera Rice', 'Aromatic cumin-tempered basmati rice', 120.00, TRUE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Breads & Lassi' WHERE c.code = 'SHER_E_PUNJAB';

-- 8. Amul Dairy (+7 items -> 13 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Amul Kesar Pista Scoop (Double)', 'Saffron & pistachio rich dairy ice cream', 85.00, TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Roasted Almond Scoop', 'Creamy vanilla ice cream with crunchy roasted almonds', 90.00, TRUE, TRUE, TRUE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Death By Chocolate Sundae', 'Multi-scoop chocolate sundae with hot fudge & brownie', 210.00, TRUE, TRUE, TRUE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Oreo Thick Shake', 'Real Amul milk & ice cream blended with Oreo cookies', 150.00, TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Gold Kaju Shake', 'Rich cashew & saffron milk shake', 165.00, TRUE, TRUE, FALSE, TRUE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Butter Masala Maggi', 'Hot Maggi finished with a cube of Amul butter', 80.00, TRUE, TRUE, FALSE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Butter Snacks' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Cheese Puff', 'Flaky baked puff stuffed with spicy paneer & Amul cheese', 55.00, TRUE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Butter Snacks' WHERE c.code = 'AMUL_DAIRY';

-- 9. McDonald's (+6 items -> 12 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'McVeggie Burger', 'Crispy vegetable patty with creamy mayo & shredded lettuce', 115.00, TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'McSpicy Chicken Burger', 'Juicy spicy chicken patty with creamy lettuce sauce', 169.00, FALSE, TRUE, TRUE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'Filet-O-Fish Burger', 'Tender fish fillet with tangy tartar sauce & cheddar', 149.00, FALSE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'Veg Maharaja Mac', 'Double corn & cheese patty with jalapenos & cocktail sauce', 189.00, TRUE, TRUE, FALSE, TRUE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'Chicken McNuggets (6 Pcs)', 'Golden crispy bite-sized chicken nuggets', 165.00, FALSE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Fries, McCafe & Desserts' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'McCafe Iced Coffee', 'Smooth chilled espresso with milk', 145.00, TRUE, TRUE, FALSE, FALSE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Fries, McCafe & Desserts' WHERE c.code = 'MCDONALDS';

-- 10. KFC (+6 items -> 12 total)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Tandoori Zinger Burger', 'Crunchy chicken fillet with smoky tandoori mayo', 229.00, FALSE, TRUE, TRUE, TRUE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Chatpata Chana Burger', 'Crispy spiced chana patty with tangy sauce', 69.00, TRUE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Veg Rice Bowl', 'Spiced rice bowl topped with crispy veg patty & gravy', 189.00, TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Hot Wings (4 Pcs)', 'Spicy, crispy seasoned chicken wings', 179.00, FALSE, TRUE, TRUE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Boneless Chicken Strips (3 Pcs)', 'Tender crispy boneless chicken strips with dip', 169.00, FALSE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Hot & Crispy Bucket (8 Pcs)', '8 pieces of KFC signature Hot & Crispy chicken', 649.00, FALSE, TRUE, TRUE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC';
