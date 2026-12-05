-- Replace The Belgian Waffle Co. placeholder menu with full 24-item menu from screenshots
DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'BELGIAN_WAFFLE';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'BELGIAN_WAFFLE';

INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Classic Waffle', 'Classic crispy golden waffles', 1, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Chocolatey Waffle', 'Melted Belgian chocolate & butterscotch waffles', 2, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Crème Waffle', 'Cheesecake & fruit/spread layered waffles', 3, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Double Chocolatey Waffle', 'Signature dark choco base waffles', 4, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Waffle Sundae', 'Ice cream sundaes with crispy waffle bites', 5, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Waffle with Ice Cream', 'Warm waffles paired with ice cream', 6, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Waffle Crisps', 'Thin crunchy waffle crisps packs', 7, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT id, 'Shakes', 'Thick Belgian chocolate & cookie shakes', 8, TRUE FROM canteens WHERE code = 'BELGIAN_WAFFLE';

-- 1. Classic Waffle (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Honey Butter Waffle', 'Classic Crispy Waffle + Warm Melted Butter and Golden Honey Drizzle.', 105.00, '/assets/img/menu/belgian-waffle/honey-butter-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Maple Butter Waffle', 'Classic Crispy Waffle + Warm Melted Butter and Maple Syrup Drizzle.', 105.00, '/assets/img/menu/belgian-waffle/maple-butter-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Almond Cocoa Butter Waffle', 'Classic Crispy Waffle + Cocoa Butter Topped with Roasted Almonds.', 185.00, '/assets/img/menu/belgian-waffle/almond-cocoa-butter-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Classic Waffle' WHERE c.code = 'BELGIAN_WAFFLE';

-- 2. Chocolatey Waffle (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Belgian Milk Waffle', 'Classic Crispy Waffle with melted Belgian Chocolate Milk.', 165.00, '/assets/img/menu/belgian-waffle/belgian-milk-waffle.jpg', TRUE, TRUE, TRUE, FALSE, 500
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Belgian Dark Waffle', 'Classic Crispy Waffle with melted Belgian Chocolate Dark.', 165.00, '/assets/img/menu/belgian-waffle/belgian-dark-waffle.jpg', TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Butterscotch Crunch Waffle', 'Classic Crispy Waffle + Crunchy Butterscotch Fudge.', 170.00, '/assets/img/menu/belgian-waffle/butterscotch-crunch-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE';

-- 3. Crème Waffle (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Blueberry Crème Waffle', 'Classic Crispy Waffle layered with creamy Cheesecake filling & fresh Blueberry Compote.', 185.00, '/assets/img/menu/belgian-waffle/blueberry-creme-waffle.jpg', TRUE, TRUE, FALSE, TRUE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Crème Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Biscoff Crème Waffle', 'Classic Crispy Waffle layered with creamy Cheesecake & Lotus Biscoff filling.', 195.00, '/assets/img/menu/belgian-waffle/biscoff-creme-waffle.jpg', TRUE, TRUE, TRUE, TRUE, 490
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Crème Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Nutella Crème Waffle', 'Classic Crispy Waffle layered with creamy Cheesecake & Nutella filling.', 220.00, '/assets/img/menu/belgian-waffle/nutella-creme-waffle.jpg', TRUE, TRUE, TRUE, FALSE, 260
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Crème Waffle' WHERE c.code = 'BELGIAN_WAFFLE';

-- 4. Double Chocolatey Waffle (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Chocobite Overload Dark Waffle', 'Signature Dark Choco Waffle overloaded with rich dark chocolate.', 175.00, '/assets/img/menu/belgian-waffle/chocobite-overload-dark-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Double Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Chocobite Overload Milk Waffle', 'Signature Dark Choco Waffle overloaded with Belgian milk chocolate.', 175.00, '/assets/img/menu/belgian-waffle/chocobite-overload-milk-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Double Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Dark & White Fantasy Waffle', 'Signature Dark Choco Waffle + Fondant of Melted Belgian White Choco.', 175.00, '/assets/img/menu/belgian-waffle/dark-white-fantasy-waffle.jpg', TRUE, TRUE, FALSE, TRUE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Double Chocolatey Waffle' WHERE c.code = 'BELGIAN_WAFFLE';

-- 5. Waffle Sundae (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Lotus Biscoff Sundae (S)', 'Dense vanilla ice cream paired with crispy waffle & Lotus Biscoff.', 130.00, '/assets/img/menu/belgian-waffle/lotus-biscoff-sundae-s.jpg', TRUE, TRUE, FALSE, FALSE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Sundae' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Lotus Biscoff Sundae (L)', 'Dense vanilla ice cream paired with crispy waffle & Lotus Biscoff (Large).', 160.00, '/assets/img/menu/belgian-waffle/lotus-biscoff-sundae-l.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Sundae' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Choco Brownie Sundae (S)', 'Choco ice cream topped with brownie & crispy waffle.', 130.00, '/assets/img/menu/belgian-waffle/choco-brownie-sundae-s.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Sundae' WHERE c.code = 'BELGIAN_WAFFLE';

-- 6. Waffle with Ice Cream (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Choco Fudge Vanilla Waffle', 'Classic Crispy Waffle + Layer of Choco Fudge Sauce Topped with Vanilla Ice Cream.', 185.00, '/assets/img/menu/belgian-waffle/choco-fudge-vanilla-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle with Ice Cream' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Choco Fudge Waffle', 'Classic Crispy Waffle + Layer of Choco Fudge Sauce Topped with Choco Ice Cream.', 185.00, '/assets/img/menu/belgian-waffle/choco-fudge-waffle.jpg', TRUE, TRUE, FALSE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle with Ice Cream' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Rocky Road', 'Signature Dark Choco Waffle Loaded with Vanilla Ice Cream & Melted Chocolate.', 205.00, '/assets/img/menu/belgian-waffle/rocky-road.jpg', TRUE, TRUE, TRUE, FALSE, 225
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle with Ice Cream' WHERE c.code = 'BELGIAN_WAFFLE';

-- 7. Waffle Crisps (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Waffle Crisps - Double Chocolate Flavour', 'Thin Crunchy Wholesome And Delightfully Addictive Double Chocolate Crisps.', 114.29, '/assets/img/menu/belgian-waffle/waffle-crisps-double-chocolate.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Crisps' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Waffle Crisps - Chocolate Flavour', 'Thin Crunchy Wholesome And Delightfully Addictive Chocolate Crisps.', 114.29, '/assets/img/menu/belgian-waffle/waffle-crisps-chocolate.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Crisps' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Waffle Crisps - Cookie and Cream Flavour', 'Thin Crunchy Wholesome Cookie and Cream Waffle Crisps.', 114.29, '/assets/img/menu/belgian-waffle/waffle-crisps-cookie-cream.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Waffle Crisps' WHERE c.code = 'BELGIAN_WAFFLE';

-- 8. Shakes (3 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'KitKat Shake', 'A Chocoy Shake topped with Kit Kat bits.', 185.00, '/assets/img/menu/belgian-waffle/kitkat-shake.jpg', TRUE, TRUE, TRUE, FALSE, 480
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Belgian Chocomelt Shake', 'Signature Belgian Chocolate dark shake.', 175.00, '/assets/img/menu/belgian-waffle/belgian-chocomelt-shake.jpg', TRUE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes' WHERE c.code = 'BELGIAN_WAFFLE'
UNION ALL
SELECT c.id, cat.id, 'Oreo Shake', 'Thick shake blended with tons of chocolate Oreos.', 175.00, '/assets/img/menu/belgian-waffle/oreo-shake.jpg', TRUE, TRUE, FALSE, FALSE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Shakes' WHERE c.code = 'BELGIAN_WAFFLE';
