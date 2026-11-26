# Deployment Guide - Mekong Mobile Smart CRM

## 1. System Requirements

- Docker Desktop with Docker Compose support.
- Git for cloning the repository.
- Available ports 3000 and 8080.
- Internet access for downloading images and dependencies.

Technology stack: Java 17, Spring Boot, React, Nginx, and MySQL 8.0.

## 2. Installation

Clone the repository:

```bash
git clone https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git
cd cdtn1-nguyenducphuoc-l2
```

## 3. Two-Command Deployment

After cloning the repository, run the following two commands.

### Windows CMD

```cmd
copy .env.example .env
docker compose up -d
```

### Linux, macOS, or Git Bash

```bash
cp .env.example .env
docker compose up -d
```

No manual environment configuration is required.

The .env.example file contains a predefined database password for local demonstration only. Do not reuse this password in production.

Docker Compose builds the application images when needed, starts MySQL, waits for its healthcheck, and starts the backend and frontend.

On a new database volume, SQL scripts in data/mysql/ initialize the schema and seed data.

### Application URLs

| Component | URL |
|---|---|
| Frontend | http://localhost:3000 |
| Backend API | http://localhost:8080/api/tickets |
| Ticket API through Nginx | http://localhost:3000/api/tickets |
| Issue Category API | http://localhost:3000/api/issue-categories |

API documentation: [API Docs](api-docs/README.md).

## 4. Deployment Verification

Check container status:

```cmd
docker compose ps
```

Expected results:

- MySQL: Healthy.
- Backend: Running on port 8080.
- Frontend: Running on port 3000.

Verify the ticket API:

```cmd
curl.exe -i http://localhost:3000/api/tickets
```

Expected result: HTTP 200 with JSON data containing two sample tickets:

- DEMO-TICKET-001
- DEMO-TICKET-002

Verify the issue category API:

```cmd
curl.exe -i http://localhost:3000/api/issue-categories
```

Expected result: HTTP 200 with three seeded issue categories.

Open http://localhost:3000 and verify that the warranty ticket listing displays the sample records.

## 5. Automated Backend Testing

Ensure that the Docker Compose services are running.

From the project root in Windows CMD, run:

```cmd
docker run --rm --network cdtn1-nguyenducphuoc-l2_default --env-file .env -e SPRING_DATASOURCE_URL=jdbc:mysql://db:3306/mekong_mobile -v "%cd%\backend:/app" -w /app maven:3.9-eclipse-temurin-17 mvn -B test
```

If the project directory or Compose project name is different, replace the network name with the actual Compose network name.

Use the following command to list available networks:

```cmd
docker network ls
```

Previously verified test results:

- Tests run: 7.
- Failures: 0.
- Errors: 0.
- Skipped: 0.
- Maven result: BUILD SUCCESS.

Run automated tests against an isolated demonstration database.

## 6. Troubleshooting

### Docker Engine unavailable

Start Docker Desktop and wait until the Docker Engine is running.

### Missing environment variables

Ensure that .env was copied from the updated .env.example file.

### Database connection error

Check the MySQL container status and logs:

```cmd
docker compose ps
docker compose logs db
```

An existing database volume may retain its original password. Do not delete existing database volumes without a backup.

### Port conflict

Ensure that ports 3000 and 8080 are available before deployment.

### Backend startup failure

```cmd
docker compose logs backend
```

### Frontend cannot access the API

Verify backend availability and Nginx API forwarding.

## 7. Shutdown and Security

Stop the application without deleting database data:

```cmd
docker compose down
```

Do not use docker compose down -v unless intentionally deleting the database volume and its stored data.

Security limitations:

- The predefined password is for local demonstration only.
- Do not commit the .env file.
- Authentication and role-based authorization are not implemented.
- Production HTTPS is not configured.
- Do not expose this prototype publicly.

## 8. Deployment Retest Evidence

Retest date: 2026-11-26.

Environment: Independent local repository clone with a new Docker network and MySQL volume.

| Verification | Result |
|---|---|
| Two-command deployment | PASS |
| No manual environment configuration | PASS |
| MySQL healthcheck | PASS |
| Backend startup | PASS |
| Frontend startup | PASS |
| Ticket API - HTTP 200 | PASS |
| Two seeded warranty tickets | PASS |
| Issue Category API - HTTP 200 | PASS |
| Three seeded issue categories | PASS |
| Frontend ticket listing | PASS |

### Evidence

- [Two-command deployment retest](screenshots/bt3-retest-two-command-success.png).
- [Previous Docker frontend verification](screenshots/bt3-docker-frontend-success.png).
- [Previous clean clone verification](screenshots/bt3-clean-clone-success.png).
- [Previous Maven test results](screenshots/bt3-maven-7-tests-pass.png).

The updated environment configuration was successfully verified without manual password configuration.

The final GitHub release tag must be verified separately before submission.

## 9. Release v1.0 Deployment Verification

### 9.1. Release Information

- Verification date: November 26, 2026.
- Release tag: v1.0.
- Commit: 931f36a0209873db6e74001bebfc4eb5c7bc0294.
- Environment: Windows and Docker Desktop.
- Database: MySQL 8.0 with a newly created volume.
- Source: Fresh clone directly from GitHub.

### 9.2. Clone the Release

```bash
git clone --branch v1.0 https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git
cd cdtn1-nguyenducphuoc-l2
```

The detached HEAD state is expected when checking out a release tag.

### 9.3. Two-Command Deployment

Windows CMD:

```cmd
copy .env.example .env
docker compose up -d
```

Linux, macOS or Git Bash:

```bash
cp .env.example .env
docker compose up -d
```

No additional manual configuration is required for the demo environment.

The Windows CMD procedure was successfully verified on November 26, 2026.

### 9.4. Verification Results

| Verification item | Actual result | Status |
| --- | --- | --- |
| Remote release tag | v1.0 exists and points to commit 931f36a | PASS |
| Fresh clone | Successfully cloned from GitHub | PASS |
| Environment file | Successfully copied without manual editing | PASS |
| Docker Compose | Running 7/7 | PASS |
| MySQL | Healthy with a new volume | PASS |
| Backend | Running on port 8080 | PASS |
| Frontend | Running on port 3000 | PASS |
| GET /api/tickets | HTTP 200 with two demo tickets | PASS |
| GET /api/issue-categories | HTTP 200 with three issue categories | PASS |
| Frontend interface | Two demo tickets displayed correctly | PASS |

Total: 10/10 verification criteria passed.

### 9.5. Application Access

- Frontend: http://localhost:3000
- Backend: http://localhost:8080
- API Documentation: [API Docs](api-docs/README.md)
- Detailed verification results: [Test Report](test-report.md)

### 9.6. Deployment Evidence

![Release v1.0 deployment success](screenshots/bt3-v1-release-frontend-success.png)

### 9.7. Conclusion

Release v1.0 was successfully deployed from a fresh GitHub clone using exactly two deployment commands after cloning.

BUG-04, related to the missing database environment variable, was confirmed fixed on the published release.

Release URL:

https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2/tree/v1.0

The prototype is suitable for demonstration and academic evaluation. Authentication, authorization, HTTPS and production security hardening remain outside the current implementation.

This verification section and its screenshot were added to the main branch after release testing. The original v1.0 tag remains unchanged.
