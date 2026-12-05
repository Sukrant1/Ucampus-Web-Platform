-- Seed initial reference data for UCampus

INSERT INTO roles (name) VALUES
    ('ROLE_STUDENT'),
    ('ROLE_ADMIN'),
    ('ROLE_STAFF');

INSERT INTO canteens (name, code, location, opening_time, closing_time, is_active) VALUES
    ('Central Campus Canteen', 'MAIN_CANTEEN', 'Ground Floor, Student Activity Center', '07:30:00', '21:30:00', TRUE);

INSERT INTO categories (canteen_id, name, description, display_order, is_active) VALUES
    (1, 'South Indian', 'Crispy dosas, idlis, and filter coffee', 1, TRUE),
    (1, 'North Indian Meals', 'Hearty thalis, parathas, and rice bowls', 2, TRUE),
    (1, 'Wraps & Burgers', 'Quick grilled sandwiches, rolls, and burgers', 3, TRUE),
    (1, 'Beverages', 'Fresh juices, cold coffee, and masala chai', 4, TRUE),
    (1, 'Snacks & Desserts', 'Samosas, brownies, and quick bites', 5, TRUE);

INSERT INTO menu_items (canteen_id, category_id, name, description, price, image_url, is_vegetarian, is_available, is_featured, is_special, stock_quantity, order_count) VALUES
    (1, 1, 'Masala Dosa', 'Golden crispy rice crepe stuffed with spiced potato masala, served with sambar and coconut chutney.', 65.00, 'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, TRUE, TRUE, 50, 142),
    (1, 1, 'Idli Sambar (3 pcs)', 'Steamed fluffy rice cakes served hot with aromatic lentil sambar and fresh chutneys.', 45.00, 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, FALSE, FALSE, 60, 98),
    (1, 2, 'Paneer Butter Masala Bowl', 'Rich tomato-cashew gravy with soft paneer cubes served over steamed jeera rice.', 130.00, 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, TRUE, FALSE, 35, 115),
    (1, 2, 'Chicken Tikka Rice Bowl', 'Char-grilled spiced chicken tikka served with fragrant basmati rice and mint yogurt.', 155.00, 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=800&q=80', FALSE, TRUE, TRUE, TRUE, 30, 128),
    (1, 3, 'Crispy Veg Burger', 'Herb-crusted veggie patty with cheddar, lettuce, and smoky chipotle mayo in a toasted brioche bun.', 85.00, 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, FALSE, FALSE, 40, 87),
    (1, 3, 'Grilled Chicken Kathi Roll', 'Flaky paratha wrap filled with tandoori chicken strips, pickled onions, and green chutney.', 110.00, 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?auto=format&fit=crop&w=800&q=80', FALSE, TRUE, TRUE, FALSE, 35, 104),
    (1, 4, 'Iced Cold Coffee', 'Double-shot espresso blended with chilled milk and vanilla ice cream.', 60.00, 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, TRUE, TRUE, 80, 165),
    (1, 4, 'Masala Chai', 'Freshly brewed Assam tea infused with crushed ginger and cardamom.', 20.00, 'https://images.unsplash.com/photo-1561336313-0bd5e0b27ec8?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, FALSE, FALSE, 100, 210),
    (1, 5, 'Punjabi Samosa (2 pcs)', 'Crisp golden pastry triangles stuffed with spiced potatoes and green peas, served with tamarind chutney.', 35.00, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, FALSE, FALSE, 75, 190),
    (1, 5, 'Warm Chocolate Brownie', 'Fudgy dark chocolate walnut brownie served warm.', 70.00, 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=800&q=80', TRUE, TRUE, FALSE, TRUE, 25, 72);
