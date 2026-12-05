# API Documentation

Interactive OpenAPI/Swagger UI is available at `http://localhost:8080/swagger-ui.html` when the backend is running.
A Postman collection is also available at `docs/postman/ucampus-api.postman_collection.json`.

## Endpoint Groups (`/api/v1`)
- **Auth & Profile:** `/auth/register`, `/auth/login`, `/auth/logout`, `/auth/me`, `/auth/csrf`, `/users/me`, `/users/me/password`
- **Public Menu:** `GET /categories`, `GET /menu`, `GET /menu/highlights`, `GET /menu/{id}`
- **Student Cart:** `GET /cart`, `POST /cart/items`, `PUT /cart/items/{id}`, `DELETE /cart/items/{id}`
- **Student Orders:** `POST /orders`, `GET /orders`, `GET /orders/active`, `GET /orders/{id}`, `PATCH /orders/{id}/cancel`
- **Payments:** `POST /payments/initiate`, `POST /payments/verify`
- **Staff Queue:** `GET /staff/orders`, `PATCH /staff/orders/{id}/status`
- **Admin:** `GET /admin/dashboard`, `GET /admin/reports/sales`, CRUD `/admin/categories/**`, CRUD `/admin/menu/**`, `GET /admin/orders`, `GET /admin/users`, `PATCH /admin/users/{id}/status`
