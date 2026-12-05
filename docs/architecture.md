# UCampus Architecture

## Overview
UCampus is a **modular monolith** built with Spring Boot 3.4.5 and a static ES6-module frontend served via Nginx.

## Backend Layers
- **Controllers (`com.ucampus.controller`)**: REST endpoints under `/api/v1/**`, returning `ApiResponse<T>`.
- **Services (`com.ucampus.service`)**: Transactional business logic, ownership checks, stock updates, and `PaymentGateway` orchestration.
- **Repositories (`com.ucampus.repository`)**: Spring Data JPA + `JpaSpecificationExecutor` for dynamic menu/order filtering.
- **Security (`com.ucampus.security`)**:
  - Stateless JWT stored in `HttpOnly` cookie (`UCAMPUS_TOKEN`).
  - Double-submit CSRF cookie (`XSRF-TOKEN`) validated via `X-XSRF-TOKEN` header.
  - Role-based access control (`ROLE_STUDENT`, `ROLE_STAFF`, `ROLE_ADMIN`).

## Order State Machine
`PLACED` -> `ACCEPTED` / `REJECTED` / `CANCELLED`  
`ACCEPTED` -> `PREPARING` / `CANCELLED`  
`PREPARING` -> `READY_FOR_PICKUP`  
`READY_FOR_PICKUP` -> `COMPLETED`
