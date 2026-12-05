-- Seed 10 Campus Food Court Outlets and their Menus

-- Deactivate the generic MAIN_CANTEEN so the 10 branded outlets are shown in the directory
UPDATE canteens SET is_active = FALSE WHERE code = 'MAIN_CANTEEN';

-- 1-10 Outlets
INSERT INTO canteens (name, code, location, opening_time, closing_time, is_active) VALUES
('Domino''s Pizza', 'DOMINOS', 'Food Court, Counter 1', '10:00:00', '22:30:00', TRUE),
('La Pino''z Pizza', 'LA_PINOZ', 'Food Court, Counter 2', '10:30:00', '22:30:00', TRUE),
('Burger King', 'BURGER_KING', 'Food Court, Counter 3', '10:00:00', '22:00:00', TRUE),
('Starbucks', 'STARBUCKS', 'Student Plaza, Ground Floor', '08:00:00', '22:00:00', TRUE),
('The Belgian Waffle Co.', 'BELGIAN_WAFFLE', 'Food Court, Kiosk 4', '10:30:00', '22:00:00', TRUE),
('Chai Churi', 'CHAI_CHURI', 'Academic Block Courtyard', '08:00:00', '21:30:00', TRUE),
('Sher-E-Punjab', 'SHER_E_PUNJAB', 'Food Court, Counter 5', '11:00:00', '22:00:00', TRUE),
('Amul Dairy', 'AMUL_DAIRY', 'Hostel Road Kiosk', '07:30:00', '22:30:00', TRUE),
('McDonald''s', 'MCDONALDS', 'Food Court, Counter 6', '09:00:00', '22:30:00', TRUE),
('KFC', 'KFC', 'Food Court, Counter 7', '11:00:00', '22:30:00', TRUE);

-- 1. Domino's Pizza Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Veg Pizzas', 'Hand-tossed vegetarian pizzas', 1, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Non-Veg Pizzas', 'Signature chicken pizzas', 2, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Sides & Desserts', 'Garlic breads and lava cakes', 3, TRUE FROM canteens WHERE code = 'DOMINOS';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Margherita (Medium)', 'Classic delight with 100% real mozzarella cheese', 245.00, TRUE, TRUE, TRUE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Farmhouse (Medium)', 'Delightful combination of onion, capsicum, tomato & grilled mushroom', 465.00, TRUE, TRUE, TRUE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Peppy Paneer (Medium)', 'Flavorful trio of juicy paneer, crisp capsicum with spicy red paprika', 485.00, TRUE, TRUE, FALSE, TRUE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese n Corn (Regular)', 'Sweet & juicy golden corn and mozzarella cheese', 209.00, TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Pepper Barbecue Chicken (Medium)', 'Pepper barbecue chicken with extra cheese', 455.00, FALSE, TRUE, TRUE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizzas' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Garlic Breadsticks', 'Baked to perfection, brushed with garlic butter', 109.00, TRUE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Desserts' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Choco Lava Cake', 'Warm chocolate cake with molten choco center', 119.00, TRUE, TRUE, FALSE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Desserts' WHERE c.code = 'DOMINOS';

-- 2. La Pino'z Pizza Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Signature Pizzas', 'Classic & spicy pizzas', 1, TRUE FROM canteens WHERE code = 'LA_PINOZ'
UNION ALL
SELECT id, 'Monster & Sides', 'Giant slices, garlic bread & pasta', 2, TRUE FROM canteens WHERE code = 'LA_PINOZ';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Paneer Tikka Butter Masala Pizza', 'Tandoori paneer, capsicum, onion & makhani sauce', 275.00, TRUE, TRUE, TRUE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Burn To Hell Pizza', 'Extra hot peri-peri dip, jalapenos, red paprika & olives', 275.00, TRUE, TRUE, FALSE, TRUE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Farm Villa Pizza', 'Fresh tomatoes, capsicum, onions & mozzarella', 245.00, TRUE, TRUE, FALSE, FALSE, 110
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'La Pino''z Chicken Pizza', 'Smoked chicken, peri-peri chicken & jalapenos', 295.00, FALSE, TRUE, TRUE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Signature Pizzas' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, '7 Cheezy Monster Slice', 'Giant single slice loaded with 7 cheeses', 189.00, TRUE, TRUE, TRUE, TRUE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Monster & Sides' WHERE c.code = 'LA_PINOZ'
UNION ALL
SELECT c.id, cat.id, 'Stuffed Garlic Bread', 'Cheesy jalapeno & corn stuffed garlic bread', 199.00, TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Monster & Sides' WHERE c.code = 'LA_PINOZ';

-- 3. Burger King Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Whoppers & Burgers', 'Flame-grilled Whoppers & crispy burgers', 1, TRUE FROM canteens WHERE code = 'BURGER_KING'
UNION ALL
SELECT id, 'Sides & Shakes', 'Fries, tacos & thick shakes', 2, TRUE FROM canteens WHERE code = 'BURGER_KING';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Crispy Veg Burger', 'Crispy veg patty with classic mayo & lettuce', 70.00, TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Veg Whopper', 'Signature flame-grilled veg patty with fresh veggies & sauces', 189.00, TRUE, TRUE, TRUE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Chicken Whopper', 'Flame-grilled chicken patty with smoky sauces', 209.00, FALSE, TRUE, TRUE, TRUE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Whoppers & Burgers' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Crunchy Veg Taco', 'Crispy taco shell with spiced veg filling', 70.00, TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'BK Fried Chicken (2 Pcs)', 'Crunchy golden fried chicken pieces', 195.00, FALSE, TRUE, FALSE, FALSE, 115
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING'
UNION ALL
SELECT c.id, cat.id, 'Chocolate Thick Shake', 'Rich creamy chocolate milkshake', 149.00, TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Sides & Shakes' WHERE c.code = 'BURGER_KING';

-- 4. Starbucks Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Espresso & Coffee', 'Hot & iced handcrafted espresso', 1, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Frappuccinos', 'Blended iced beverages', 2, TRUE FROM canteens WHERE code = 'STARBUCKS'
UNION ALL
SELECT id, 'Bakery & Sandwiches', 'Freshly baked croissants & sandwiches', 3, TRUE FROM canteens WHERE code = 'STARBUCKS';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Caffe Americano (Tall)', 'Rich espresso shots topped with hot water', 275.00, TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Cappuccino (Tall)', 'Dark espresso under a smoothed layer of thick milk foam', 367.00, TRUE, TRUE, TRUE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Caramel Macchiato (Tall)', 'Freshly steamed milk with vanilla syrup & caramel drizzle', 415.00, TRUE, TRUE, TRUE, TRUE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Espresso & Coffee' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Java Chip Frappuccino (Grande)', 'Mocha sauce & Frappuccino chips blended with coffee & milk', 346.00, TRUE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccinos' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Double Chocolate Chip Frappuccino', 'Rich mocha-flavored sauce with chocolaty chips', 383.00, TRUE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Frappuccinos' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Butter Croissant', 'Flaky, golden-brown French butter croissant', 252.00, TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Bakery & Sandwiches' WHERE c.code = 'STARBUCKS'
UNION ALL
SELECT c.id, cat.id, 'Tandoori Paneer Sandwich', 'Spiced tandoori paneer in toasted multigrain bread', 346.00, TRUE, TRUE, FALSE, TRUE, 115
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Bakery & Sandwiches' WHERE c.code = 'STARBUCKS';

-- 5. The Belgian Waffle Co. Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Classic & Chocolate Waffles', 'Crispy golden waff-wiches', 1, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Shakes & Pancakes', 'Waffle shakes & mini pancakes', 2, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Naked Nutella Waffle', 'Classic crispy waffle loaded with warm Nutella spread', 175.00, TRUE, TRUE, TRUE, TRUE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Belgian Chocolate Milk Waffle', 'Signature Belgian milk chocolate melted over crispy waffle', 160.00, TRUE, TRUE, TRUE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Triple Chocolate Waffle', 'Dark waffle base with white, milk & dark Belgian chocolate', 165.00, TRUE, TRUE, TRUE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Kiki & Cream (Oreo) Waffle', 'Blueberry/cream & crushed Oreo cookies in a crisp waffle', 156.00, TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Red Velvet Waffle', 'Original red velvet waffle with white chocolate & cream cheese', 165.00, TRUE, TRUE, FALSE, TRUE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic & Chocolate Waffles' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Belgian Chocolate Shake', 'Thick Belgian chocolate milkshake', 160.00, TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes & Pancakes' WHERE c.code = 'BELGIAN_WAFFLE';

-- 6. Chai Churi Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Chai & Coolers', 'Kulhad chai, iced teas & coffee', 1, TRUE FROM canteens WHERE code = 'CHAI_CHURI'
UNION ALL
SELECT id, 'Maggi & Quick Bites', 'Campus favorite Maggi, momos & sandwiches', 2, TRUE FROM canteens WHERE code = 'CHAI_CHURI';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Kulhad Masala Chai', 'Freshly brewed aromatic spiced tea served in clay kulhad', 45.00, TRUE, TRUE, TRUE, TRUE, 320
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Adrak Elaichi Chai', 'Ginger & cardamom infused homestyle chai', 40.00, TRUE, TRUE, TRUE, FALSE, 270
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Peach Iced Tea', 'Chilled brewed iced tea with peach flavor', 110.00, TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chai & Coolers' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Cheese Masala Maggi', 'Classic Maggi tossed with veggies, butter & melted cheese', 99.00, TRUE, TRUE, TRUE, FALSE, 290
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Peri-Peri Fries', 'Crispy fries dusted with zesty peri-peri masala', 110.00, TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI'
UNION ALL
SELECT c.id, cat.id, 'Paneer Tikka Grilled Sandwich', 'Smoky paneer filling toasted in herb butter bread', 149.00, TRUE, TRUE, FALSE, TRUE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Maggi & Quick Bites' WHERE c.code = 'CHAI_CHURI';

-- 7. Sher-E-Punjab Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Punjabi Mains & Thalis', 'Rich curries & hearty thalis', 1, TRUE FROM canteens WHERE code = 'SHER_E_PUNJAB'
UNION ALL
SELECT id, 'Breads & Lassi', 'Tandoori naans, kulchas & lassi', 2, TRUE FROM canteens WHERE code = 'SHER_E_PUNJAB';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Butter Chicken (Half)', 'Tandoori chicken simmered in rich tomato-butter gravy', 260.00, FALSE, TRUE, TRUE, TRUE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Paneer Butter Masala', 'Soft paneer cubes in creamy spiced makhani gravy', 220.00, TRUE, TRUE, TRUE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Dal Makhani', 'Slow-cooked black lentils finished with butter & cream', 190.00, TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Punjabi Deluxe Veg Thali', 'Dal Makhani, Paneer Curry, 2 Butter Naan, Jeera Rice, Raita & Gulab Jamun', 240.00, TRUE, TRUE, TRUE, TRUE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Punjabi Mains & Thalis' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Amritsari Aloo Kulcha with Chole', 'Crispy tandoori stuffed kulcha served with spicy chole', 130.00, TRUE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Breads & Lassi' WHERE c.code = 'SHER_E_PUNJAB'
UNION ALL
SELECT c.id, cat.id, 'Punjabi Sweet Lassi', 'Thick churned yogurt lassi topped with malai', 75.00, TRUE, TRUE, FALSE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Breads & Lassi' WHERE c.code = 'SHER_E_PUNJAB';

-- 8. Amul Dairy Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Ice Creams & Shakes', 'Amul ice creams, sundaes & chilled shakes', 1, TRUE FROM canteens WHERE code = 'AMUL_DAIRY'
UNION ALL
SELECT id, 'Butter Snacks', 'Hot snacks cooked with real Amul butter & cheese', 2, TRUE FROM canteens WHERE code = 'AMUL_DAIRY';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Amul Belgian Chocolate Scoop (Double)', 'Rich Belgian dark chocolate ice cream', 90.00, TRUE, TRUE, TRUE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Choco Bar', 'Classic vanilla ice cream coated in crisp chocolate', 30.00, TRUE, TRUE, FALSE, FALSE, 310
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Kool Cafe (Chilled)', 'Ready-to-drink creamy cold coffee', 35.00, TRUE, TRUE, FALSE, FALSE, 280
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Mango Lassi', 'Thick creamy mango lassi', 45.00, TRUE, TRUE, TRUE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Ice Creams & Shakes' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Butter Pav Bhaji', 'Spicy mashed veggie bhaji topped with generous Amul butter & 2 pavs', 110.00, TRUE, TRUE, TRUE, TRUE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Butter Snacks' WHERE c.code = 'AMUL_DAIRY'
UNION ALL
SELECT c.id, cat.id, 'Amul Cheese Grilled Sandwich', 'Toasted 3-layer sandwich loaded with Amul processed cheese', 95.00, TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Butter Snacks' WHERE c.code = 'AMUL_DAIRY';

-- 9. McDonald's Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Burgers & Meals', 'McAloo Tikki, McSpicy & Maharaja Mac', 1, TRUE FROM canteens WHERE code = 'MCDONALDS'
UNION ALL
SELECT id, 'Fries, McCafe & Desserts', 'Golden fries, shakes & McFlurry', 2, TRUE FROM canteens WHERE code = 'MCDONALDS';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'McAloo Tikki Burger', 'Iconic potato & peas patty with tangy tomato mayo', 59.00, TRUE, TRUE, TRUE, FALSE, 340
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'McSpicy Paneer Burger', 'Crispy spiced paneer patty with creamy tandoori sauce', 165.00, TRUE, TRUE, TRUE, TRUE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'McChicken Burger', 'Tender crispy chicken patty with shredded lettuce & mayo', 129.00, FALSE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Maharaja Mac', 'Double grilled chicken patties with jalapenos & habanero sauce', 199.00, FALSE, TRUE, FALSE, TRUE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Meals' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'Medium French Fries', 'World-famous golden crispy salted fries', 115.00, TRUE, TRUE, TRUE, FALSE, 295
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Fries, McCafe & Desserts' WHERE c.code = 'MCDONALDS'
UNION ALL
SELECT c.id, cat.id, 'McFlurry Oreo (Regular)', 'Creamy soft serve swirled with crushed Oreo cookies', 109.00, TRUE, TRUE, FALSE, FALSE, 225
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Fries, McCafe & Desserts' WHERE c.code = 'MCDONALDS';

-- 10. KFC Categories & Menu
INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Burgers & Rice Bowls', 'Zingers & Peri-Peri rice bowls', 1, TRUE FROM canteens WHERE code = 'KFC'
UNION ALL
SELECT id, 'Chicken & Buckets', 'Hot & Crispy chicken, popcorn & buckets', 2, TRUE FROM canteens WHERE code = 'KFC';

INSERT INTO menu_items (canteen_id, category_id, name, description, price, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Classic Chicken Zinger Burger', 'Signature crunchy chicken fillet with lettuce & spicy mayo', 219.00, FALSE, TRUE, TRUE, FALSE, 255
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Veg Zinger Burger', 'Crispy veg patty with tangy tandoori sauce', 189.00, TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Peri-Peri Chicken Rice Bowl', 'Spiced rice topped with crispy chicken strips & peri-peri gravy', 269.00, FALSE, TRUE, TRUE, TRUE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Burgers & Rice Bowls' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Hot & Crispy Chicken (2 Pcs)', 'KFC signature crunchy, juicy fried chicken', 229.00, FALSE, TRUE, TRUE, FALSE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Chicken Popcorn (Medium)', 'Bite-sized crispy golden chicken popcorn', 220.00, FALSE, TRUE, TRUE, FALSE, 260
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC'
UNION ALL
SELECT c.id, cat.id, 'Mingles Bucket (For Two)', '4 Hot Wings, 2 Boneless Strips, Medium Popcorn & Pepsi', 309.00, FALSE, TRUE, FALSE, TRUE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chicken & Buckets' WHERE c.code = 'KFC';
