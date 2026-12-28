# UCampus - Smart University Canteen Management & Food Ordering System

[![Backend CI](https://github.com/Sukrant1/Ucampus-Web-Platform/actions/workflows/backend-ci.yml/badge.svg)](https://github.com/Sukrant1/Ucampus-Web-Platform/actions/workflows/backend-ci.yml)

UCampus is a full-stack web application for university canteens: students browse the menu, manage a persistent cart, schedule pickup slots, pay (Cash on Pickup or Simulated Online), and track order prep live; kitchen staff manage the live order queue; admins manage menus, categories, users, and sales analytics.

## Tech Stack
- **Backend:** Java 21 LTS, Spring Boot 3.4.5, Spring Data JPA, Spring Security (HttpOnly JWT + CSRF), Flyway, MySQL 8, OpenAPI/Swagger, H2 (tests)
- **Frontend:** HTML5, CSS3, Bootstrap 5.3, Vanilla ES6 Modules, Fetch API
- **Infrastructure:** Docker Compose (MySQL 8.0 + Spring Boot + Nginx)

## Quick Start (Docker Compose)
```bash
docker compose up --build
```
- Frontend: `http://localhost`
- Backend API: `http://localhost:8080/api/v1`
- Swagger UI: `http://localhost:8080/swagger-ui.html`

## Local Dev Accounts (`dev` profile)

Use these seeded credentials only in a local development instance. Never expose the dev profile or these defaults publicly.
- **Admin:** `admin@ucampus.edu` / `Admin@123`
- **Staff:** `staff@ucampus.edu` / `Staff@123`
- **Student:** Register at `/register.html`

## Documentation
- [Architecture](docs/architecture.md)
- [Database Design](docs/database-design.md)
- [API Documentation](docs/api-documentation.md)
- [Setup Guide](docs/setup-guide.md)
- [Testing Guide](docs/testing-guide.md)

## Automated quality checks

The GitHub Actions workflow runs the Java 21 Maven backend integration tests for backend changes and supports manual runs. Test locally with `mvn -f backend/pom.xml test`. See [CI runs](https://github.com/Sukrant1/Ucampus-Web-Platform/actions/workflows/backend-ci.yml). The CI setup and test-database isolation fix were added with AI assistance.
