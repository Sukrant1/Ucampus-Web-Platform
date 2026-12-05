# Testing Guide

## Automated Backend Integration Tests
Tests run against an in-memory H2 database (`test` profile):
```bash
mvn -f backend/pom.xml test
```

### Test Suites
- `AuthControllerTest` — Registration, duplicate email 409, HttpOnly JWT login, RBAC 401/403, logout
- `MenuControllerTest` — Categories, search/veg/availability filters, sorting, pagination
- `CartControllerTest` — Cart lifecycle, tax calculation, ownership isolation, stock/availability checks
- `OrderControllerTest` — Checkout, stock decrement, cart clearing, active/history, cancellation & stock restore
- `PaymentControllerTest` — `MOCK_ONLINE` initiate/verify (success & failure), `CASH_ON_PICKUP`, ownership checks
- `StaffOrderControllerTest` — Queue listing, valid/invalid state transitions, rejection reason & stock restore, cash settlement
- `AdminControllerTest` — Dashboard, sales report, category/menu CRUD, availability toggle, user status management
