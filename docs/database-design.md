# Database Design

Schema is managed by Flyway (`backend/src/main/resources/db/migration/`):
- `V1__init_schema.sql`: Creates 13 tables (`canteens`, `roles`, `users`, `user_roles`, `categories`, `menu_items`, `carts`, `cart_items`, `orders`, `order_items`, `payments`, `reviews`, `notifications`).
- `V2__seed_initial_data.sql`: Seeds `ROLE_STUDENT`, `ROLE_STAFF`, `ROLE_ADMIN`, `MAIN_CANTEEN`, 5 categories, and 10 menu items.

## Key Relationships
- `canteens` 1:N `categories`, `menu_items`, `orders`
- `users` 1:1 `carts` (persistent server-side cart)
- `orders` 1:N `order_items` (stores `item_name_snapshot` and `unit_price_snapshot` at checkout time)
- `orders` 1:1 `payments` (`CASH_ON_PICKUP`, `MOCK_ONLINE`, `RAZORPAY`)
