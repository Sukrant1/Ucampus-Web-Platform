-- Replace Domino's Pizza placeholder menu with full 62-item menu from dominos.docx
-- Image slots point to /assets/img/menu/dominos/<slug>.jpg (frontend falls back to category illustration until file is added)

DELETE mi FROM menu_items mi
JOIN canteens c ON mi.canteen_id = c.id
WHERE c.code = 'DOMINOS';

DELETE cat FROM categories cat
JOIN canteens c ON cat.canteen_id = c.id
WHERE c.code = 'DOMINOS';

INSERT INTO categories (canteen_id, name, description, display_order, is_active)
SELECT id, 'Veg Pizza', 'Hand-tossed & cheese volcano vegetarian pizzas', 1, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Non-Veg Pizza', 'Signature chicken pizzas & cheese volcano', 2, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Beverages', 'Chilled soft drinks, juices & water', 3, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Garlic Breads & Dips', 'Freshly baked garlic breads & signature dips', 4, TRUE FROM canteens WHERE code = 'DOMINOS'
UNION ALL
SELECT id, 'Big Big Pizza & Combos', '6-in-1 party pizzas & value meal combos', 5, TRUE FROM canteens WHERE code = 'DOMINOS';

-- 1. Veg Pizza (15 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Paneer Spice Supreme', 'Loaded with Paneer, Red Paprika, Olives and Jalapeno; The Best a No Onion No Garlic Pizza can get!.', 555.00, '/assets/img/menu/dominos/paneer-spice-supreme.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese Volcano Peppy Paneer', 'Centre loaded with Molten Cheese & topped with peppy Paneer, Capsicum & Red Paprika.', 325.00, '/assets/img/menu/dominos/cheese-volcano-peppy-paneer.jpg', TRUE, TRUE, TRUE, TRUE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Achari Do Pyaza', 'Tangy & spicy achari flavours on a super cheesy onion pizza- as desi as it gets!.', 355.00, '/assets/img/menu/dominos/achari-do-pyaza.jpg', TRUE, TRUE, FALSE, FALSE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Peppy Paneer', 'Flavorful trio of juicy paneer, crisp capsicum with spicy red paprika.', 485.00, '/assets/img/menu/dominos/peppy-paneer.jpg', TRUE, TRUE, TRUE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Veg Extravaganza', 'Black olives, capsicum, onion, grilled mushroom, corn, tomato, jalapeno & extra cheese.', 575.00, '/assets/img/menu/dominos/veg-extravaganza.jpg', TRUE, TRUE, TRUE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Mexican Green Wave', 'Mexican herbs sprinkled on onion, capsicum, tomato & jalapeno.', 495.00, '/assets/img/menu/dominos/mexican-green-wave.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Farmhouse', 'Delightful combination of onion, capsicum, tomato & grilled mushroom.', 465.00, '/assets/img/menu/dominos/farmhouse.jpg', TRUE, TRUE, TRUE, FALSE, 230
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese Overload', 'Cheese Overloaded Pizza with a medley of Mozzarella, Cheddar & Ghost Pepper flavoured Cheese..', 705.00, '/assets/img/menu/dominos/cheese-overload.jpg', TRUE, TRUE, FALSE, TRUE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese Volcano Farmhouse', 'Centre loaded with Molten Cheese & topped with Onion, Capsicum, Tomato & Grilled Mushroom.', 325.00, '/assets/img/menu/dominos/cheese-volcano-farmhouse.jpg', TRUE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese n Corn', 'A delectable combination of sweet & juicy golden corn.', 385.00, '/assets/img/menu/dominos/cheese-n-corn.jpg', TRUE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Double Cheese Margherita', 'A classic delight loaded with extra 100% real mozzarella cheese.', 385.00, '/assets/img/menu/dominos/double-cheese-margherita.jpg', TRUE, TRUE, FALSE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Margherita', 'Classic delight with 100% real mozzarella cheese.', 245.00, '/assets/img/menu/dominos/margherita.jpg', TRUE, TRUE, TRUE, FALSE, 280
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Indi Tandoori Paneer', 'It is hot. It is spicy. It is oh-so-Indian. Tandoori paneer with capsicum, red paprika & mint mayo.', 595.00, '/assets/img/menu/dominos/indi-tandoori-paneer.jpg', TRUE, TRUE, TRUE, TRUE, 200
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Veggie Paradise', 'The awesome foursome! Golden corn, black olives, capsicum, red paprika.', 495.00, '/assets/img/menu/dominos/veggie-paradise.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Fresh Veggie', 'Delectable combination of onion & capsicum, a veggie lovers pick.', 405.00, '/assets/img/menu/dominos/fresh-veggie.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Veg Pizza' WHERE c.code = 'DOMINOS';

-- 2. Non-Veg Pizza (12 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Pepper Barbecue Chicken', 'Pepper barbecue chicken for that extra zing.', 455.00, '/assets/img/menu/dominos/pepper-barbecue-chicken.jpg', FALSE, TRUE, TRUE, FALSE, 220
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese Volcano BBQ Chicken', 'Centre loaded with Molten Cheese & topped with Pepper BBQ Chicken.', 375.00, '/assets/img/menu/dominos/cheese-volcano-bbq-chicken.jpg', FALSE, TRUE, FALSE, TRUE, 170
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Spiced Double Chicken', 'Delightful combination of our spicy duo- Pepper Barbecue Chicken and Peri Peri Chicken for Chicken Lovers..', 585.00, '/assets/img/menu/dominos/spiced-double-chicken.jpg', FALSE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Indi Chicken Tikka', 'The wholesome flavour of tandoori masala with Chicken tikka, onion, red paprika & mint mayo.', 655.00, '/assets/img/menu/dominos/indi-chicken-tikka.jpg', FALSE, TRUE, TRUE, FALSE, 185
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Non Veg Supreme', 'Supreme combination of black olives, onion, capsicum, grilled mushroom, pepper barbecue chicken, peri-peri chicken & grilled chicken rashers.', 655.00, '/assets/img/menu/dominos/non-veg-supreme.jpg', FALSE, TRUE, FALSE, FALSE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Pepperoni', 'A classic American taste! Relish the delectable flavor of Chicken Pepperoni, topped with extra cheese.', 635.00, '/assets/img/menu/dominos/chicken-pepperoni.jpg', FALSE, TRUE, TRUE, FALSE, 195
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'The 5 Chicken Feast Pizza', 'Loaded with 5 different Chicken toppings - grilled Chicken Rashers, Chicken Meatballs, Chicken Tikka, herby Chicken Sausage and flavorful Chicken Keema.', 755.00, '/assets/img/menu/dominos/the-5-chicken-feast-pizza.jpg', FALSE, TRUE, FALSE, TRUE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Fiesta', 'Grilled chicken rashers, peri-peri chicken, onion & capsicum, a complete fiesta.', 605.00, '/assets/img/menu/dominos/chicken-fiesta.jpg', FALSE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Sausage', 'American classic! Spicy, herbed chicken sausage on pizza.', 375.00, '/assets/img/menu/dominos/chicken-sausage.jpg', FALSE, TRUE, FALSE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheese Volcano Double Chicken', 'Centre loaded with Molten Cheese & topped with Pepper BBQ Chicken & Peri Peri Chicken.', 375.00, '/assets/img/menu/dominos/cheese-volcano-double-chicken.jpg', FALSE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Dominator', 'Loaded with double pepper barbecue chicken, peri-peri chicken, chicken tikka & grilled chicken rashers.', 625.00, '/assets/img/menu/dominos/chicken-dominator.jpg', FALSE, TRUE, TRUE, TRUE, 215
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Golden Delight', 'Double pepper barbecue chicken, golden corn and extra cheese, true delight.', 585.00, '/assets/img/menu/dominos/chicken-golden-delight.jpg', FALSE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Non-Veg Pizza' WHERE c.code = 'DOMINOS';

-- 3. Beverages (5 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'B Natural Alphonsos from Ratnagiri (300 ml)', 'Alphonsos only from Ratnagiri with the Goodness of Fiber.', 66.67, '/assets/img/menu/dominos/b-natural-alphonsos.jpg', TRUE, TRUE, FALSE, FALSE, 110
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Packaged Water 500ml', 'Packaged Drinking Water.', 28.57, '/assets/img/menu/dominos/packaged-water-500ml.jpg', TRUE, TRUE, FALSE, FALSE, 180
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Coca Cola 475ml', 'Sparkling and Refreshing Beverage.', 66.66, '/assets/img/menu/dominos/coca-cola-475ml.jpg', TRUE, TRUE, FALSE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Sprite 475ml', 'Refreshing clear drink with a natural lemon flavour.', 66.66, '/assets/img/menu/dominos/sprite-475ml.jpg', TRUE, TRUE, FALSE, FALSE, 190
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Coca Cola Zero Sugar 330ml Can OR 475ml Bottle', '330 ml Can OR 475 ml PET Bottle - Pack may vary by store availability..', 66.66, '/assets/img/menu/dominos/coca-cola-zero-sugar.jpg', TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Beverages' WHERE c.code = 'DOMINOS';

-- 4. Garlic Breads & Dips (15 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Korean Corn & Jalapeno Garlic Bread', 'Freshly baked garlic bread infused with Korean Sweet Chili Sauce, Molten cheese, juicy corn & tangy jalapeno.', 179.00, '/assets/img/menu/dominos/korean-corn-jalapeno-gb.jpg', TRUE, TRUE, FALSE, TRUE, 165
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Makhani Corn & Jalapeno Garlic Bread', 'Freshly baked garlic bread infused with Creamy Makhani Sauce, Molten cheese, juicy corn & tangy jalapeno.', 179.00, '/assets/img/menu/dominos/makhani-corn-jalapeno-gb.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Korean Paneer Tikka Garlic Bread', 'Freshly Baked Stuffed Garlic Bread infused with Korean Sweet Chili Sauce, Molten Cheese, Onion and Paneer Tikka fillings.', 179.00, '/assets/img/menu/dominos/korean-paneer-tikka-gb.jpg', TRUE, TRUE, FALSE, FALSE, 155
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Makhani Paneer Tikka Garlic Bread', 'Freshly Baked Stuffed Garlic Bread infused with Creamy Makhani Sauce, Molten Cheese, Onion and Paneer Tikka fillings.', 179.00, '/assets/img/menu/dominos/makhani-paneer-tikka-gb.jpg', TRUE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Korean Pepperoni Garlic Bread', 'Freshly Baked Garlic Bread infused with Korean Sweet Chili Sauce, Delectable Chicken Pepperoni & molten Cheese.', 179.00, '/assets/img/menu/dominos/korean-pepperoni-gb.jpg', FALSE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Makhani Pepperoni Garlic Bread', 'Freshly Baked Garlic Bread infused with Creamy Makhani Sauce, Delectable Chicken Pepperoni & molten Cheese.', 179.00, '/assets/img/menu/dominos/makhani-pepperoni-gb.jpg', FALSE, TRUE, FALSE, FALSE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cream and Onion Dip', 'A rich and creamy dip with a delicious blend of onion and spices, inspired by international flavors!.', 30.00, '/assets/img/menu/dominos/cream-and-onion-dip.jpg', TRUE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Peri Peri Dip', 'A spicy and tangy dip with bold peri peri flavors!.', 30.00, '/assets/img/menu/dominos/peri-peri-dip.jpg', TRUE, TRUE, FALSE, FALSE, 135
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Garlic Breadsticks + Cheesy Dip', 'Enjoy the all-time favorite Garlic Breadsticks with the indulgent Cheesy Dip.', 145.00, '/assets/img/menu/dominos/garlic-breadsticks-cheesy-dip.jpg', TRUE, TRUE, FALSE, FALSE, 210
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Garlic Breadsticks', 'Baked to perfection. Your perfect pizza partner! Tastes best with dip.', 119.00, '/assets/img/menu/dominos/garlic-breadsticks.jpg', TRUE, TRUE, TRUE, FALSE, 255
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Cheesy Dip', 'An all-time favorite with your Garlic Breadsticks & Stuffed Garlic Bread for a Cheesy indulgence.', 28.57, '/assets/img/menu/dominos/cheesy-dip.jpg', TRUE, TRUE, FALSE, FALSE, 240
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Classic Stuffed Garlic Bread', 'Freshly baked garlic bread with cheese, juicy corn & tangy jalapeno.', 159.00, '/assets/img/menu/dominos/classic-stuffed-garlic-bread.jpg', TRUE, TRUE, TRUE, FALSE, 235
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Tomato Ketchup', 'Goodness of Tomato Ketchup in mini sachets.', 2.19, '/assets/img/menu/dominos/tomato-ketchup.jpg', TRUE, TRUE, FALSE, FALSE, 300
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Paneer Tikka Stuffed GB', 'Freshly Baked Stuffed Garlic Bread with Cheese, Onion and Paneer Tikka fillings.', 169.00, '/assets/img/menu/dominos/paneer-tikka-stuffed-gb.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Chicken Pepperoni Stuffed GB', 'Freshly Baked Garlic Bread stuffed with Delectable Chicken Pepperoni, Cheese and sprinkled with Basil Parsley.', 169.00, '/assets/img/menu/dominos/chicken-pepperoni-stuffed-gb.jpg', FALSE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Garlic Breads & Dips' WHERE c.code = 'DOMINOS';

-- 5. Big Big Pizza & Combos (15 items)
INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, order_count)
SELECT c.id, cat.id, 'Big Big 6in1 Cheeseburst - Veg', 'Big Big Pizza meets iconic Cheeseburst crust, bursting with gooey molten cheese and 6 bestseller veg flavours..', 999.00, '/assets/img/menu/dominos/big-big-6in1-cheeseburst-veg.jpg', TRUE, TRUE, TRUE, TRUE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Big Big 6in1 Pizza - Non Veg', '6 Chicken Bangers in 1 Epic Pan Pizza: Pepper Barbeque Chicken, Chicken Dominator, Chicken Fiesta, Spiced Double Chicken, Chicken Golden Delight.', 999.00, '/assets/img/menu/dominos/big-big-6in1-non-veg.jpg', FALSE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Big Big 6in1 Lavaburst - Veg', 'Big Big crust oozing with molten cheddar cheese with six bestseller veg flavours..', 1199.00, '/assets/img/menu/dominos/big-big-6in1-lavaburst-veg.jpg', TRUE, TRUE, FALSE, FALSE, 115
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Big Big 6in1 Cheeseburst - Non Veg', 'Big Big Pizza meets iconic Cheeseburst crust, bursting with gooey molten cheese and 6 bestseller non veg flavours..', 1199.00, '/assets/img/menu/dominos/big-big-6in1-cheeseburst-non-veg.jpg', FALSE, TRUE, FALSE, FALSE, 120
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Big Big 6in1 Pizza - Veg', '6 Veggie Blockbusters in 1 Epic Pan Pizza: Corn N Cheese, Peppy Paneer, Farmhouse, Mexican Green Wave, Veg Paradise, Margherita.', 799.00, '/assets/img/menu/dominos/big-big-6in1-veg.jpg', TRUE, TRUE, TRUE, FALSE, 160
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Big Big 6in1 Lavaburst - Non Veg', 'Big Big crust oozing with molten cheddar cheese with six bestseller non-veg flavours..', 1399.00, '/assets/img/menu/dominos/big-big-6in1-lavaburst-non-veg.jpg', FALSE, TRUE, FALSE, FALSE, 105
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 2: Veg Extravaganza & Indi Tandoori Paneer', 'Regular Veg Extravaganza & Indi Tandoori Paneer + Garlic Bread + Coke.', 699.14, '/assets/img/menu/dominos/meal-for-2-veg-extravaganza-tandoori.jpg', TRUE, TRUE, FALSE, FALSE, 145
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 4: Veg Loaded Pizza', 'Regular Veg Extravaganza + Regular Veg Paradise Pizza + Regular Indi Tandoori Paneer + Regular Farmhouse.', 989.00, '/assets/img/menu/dominos/meal-for-4-veg-loaded.jpg', TRUE, TRUE, FALSE, FALSE, 125
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 4: Non Veg Pizza Mania Value', '2 PM Pepper Barbecue Chicken + PM Chicken Sausage + PM Non Veg Loaded.', 479.00, '/assets/img/menu/dominos/meal-for-4-non-veg-mania.jpg', FALSE, TRUE, FALSE, FALSE, 135
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 4: Veg Cheesy Pizza', 'Regular Fresh Veggie + Regular Peppy Paneer + Regular Corn n Cheese + Regular Farmhouse.', 819.00, '/assets/img/menu/dominos/meal-for-4-veg-cheesy.jpg', TRUE, TRUE, FALSE, FALSE, 130
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Garlic Breadsticks + Beverage', 'Enjoy the all time favourite Garlic Breadsticks with Coke.', 169.00, '/assets/img/menu/dominos/garlic-breadsticks-beverage.jpg', TRUE, TRUE, FALSE, FALSE, 175
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 4: Non Veg Supreme & Chicken Dominator', 'Medium Non-veg Supreme + Medium Chicken Dom + Garlic Bread + 2 Coke.', 1230.80, '/assets/img/menu/dominos/meal-for-4-non-veg-supreme-dominator.jpg', FALSE, TRUE, FALSE, FALSE, 115
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 2: Veg Paradise & Farmhouse', 'Regular Veg Paradise + Regular Farmhouse + Garlic Bread + Coke.', 619.14, '/assets/img/menu/dominos/meal-for-2-veg-paradise-farmhouse.jpg', TRUE, TRUE, FALSE, FALSE, 150
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 4: Veg Extravaganza & Indi Tandoori Paneer', 'Medium Veg Extravaganza & Medium Indi Tandoori Paneer + Garlic Bread + 2 Coke.', 1220.80, '/assets/img/menu/dominos/meal-for-4-veg-extravaganza-tandoori.jpg', TRUE, TRUE, FALSE, FALSE, 110
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS'
UNION ALL
SELECT c.id, cat.id, 'Meal for 2: Pepper BBQ Chicken & Spiced Double Chicken', 'Regular Pepper BBQ & Regular Spiced Double Chicken + Garlic Bread + Coke.', 659.14, '/assets/img/menu/dominos/meal-for-2-pepper-bbq-spiced-chicken.jpg', FALSE, TRUE, FALSE, FALSE, 140
FROM canteens c JOIN categories cat ON cat.canteen_id = c.id AND cat.name = 'Big Big Pizza & Combos' WHERE c.code = 'DOMINOS';
