# Setup Guide

## Prerequisites
- Java 21 LTS
- Maven 3.9+
- Docker & Docker Compose (for MySQL 8 or full-stack run)

## Option 1: Full-Stack via Docker Compose
```bash
docker compose up --build
```
Open `http://localhost` in your browser.

## Option 2: Local Backend + MySQL
1. Start MySQL 8:
   ```bash
   docker compose up -d mysql
   ```
2. Run the Spring Boot backend (`dev` profile):
   ```bash
   mvn -f backend/pom.xml spring-boot:run -Dspring-boot.run.profiles=dev
   ```
3. Serve `frontend/` with any static server (e.g., `npx serve frontend -l 3000` or VS Code Live Server).
