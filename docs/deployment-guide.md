\# Deployment Guide – Mekong Mobile Smart CRM



\## 1. System Requirements



The application requires:



\- Docker Desktop with Docker Compose support.

\- Git for cloning the repository.

\- Available ports 3000 and 8080.

\- Internet access for downloading Docker images and dependencies.



The application uses Java 17, Spring Boot, React, Nginx, and MySQL 8.0.



\## 2. Installation and Configuration



Clone the source code:



```cmd

git clone https://github.com/biuly1104/cdtn1-nguyenducphuoc-l2.git

cd cdtn1-nguyenducphuoc-l2

```



Create the environment configuration file:



```cmd

copy .env.example .env

```



Open `.env` and configure a strong password:



```env

DB\_PASSWORD=your\_secure\_password

```



Do not commit the `.env` file or disclose the database password.



\## 3. Build and Start the Application



From the project root, run:



```cmd

docker compose up -d --build

```



Docker Compose builds the backend and frontend images, starts MySQL, and waits for the database health check before starting the backend.



On a new database volume, initialization scripts in `data/mysql/` create the schema and insert sample data.



Access the application:



\- Frontend: http://localhost:3000

\- Backend API: http://localhost:8080/api/tickets

\- API through Nginx: http://localhost:3000/api/tickets



\## 4. Verification and Automated Testing



Verify that the containers are running:



```cmd

docker compose ps

```



Check the ticket API:



```cmd

curl.exe -i http://localhost:3000/api/tickets

```



Expected result: HTTP 200 with JSON ticket data.



To run the automated backend tests using Maven and the running Docker database, execute the following command in Windows CMD from the project root:



```cmd

docker run --rm --network cdtn1-nguyenducphuoc-l2\_default --env-file .env -e SPRING\_DATASOURCE\_URL=jdbc:mysql://db:3306/mekong\_mobile -v "%cd%\\backend:/app" -w /app maven:3.9-eclipse-temurin-17 mvn -B test

```



The test suite contains seven tests: one application context test and six service tests.



Verified result: 7 tests passed, 0 failures, 0 errors, 0 skipped; Maven BUILD SUCCESS.



\## 5. Troubleshooting and Shutdown



\*\*Database connection error:\*\* Confirm that the MySQL container is healthy and `DB\_PASSWORD` is configured in `.env`.



\*\*Port conflict:\*\* Stop the application already using ports 3000 or 8080, or modify the published ports in `docker-compose.yml`.



\*\*Backend startup failure:\*\* Inspect logs using:



```cmd

docker compose logs backend

```



\*\*Frontend cannot access the API:\*\* Verify that the backend is running and Nginx is forwarding `/api/` requests correctly.



Stop the application without deleting database data:



```cmd

docker compose down

```



Do not use `docker compose down -v` unless intentionally deleting the database volume and its stored data.



\## Deployment Verification Evidence



\- `docs/screenshots/bt3-docker-frontend-success.png`

\- `docs/screenshots/bt3-clean-clone-success.png`

\- `docs/screenshots/bt3-maven-7-tests-pass.png`



The application was successfully deployed from a clean GitHub clone using an independent MySQL Docker volume. The frontend displayed two sample warranty tickets, and the API returned HTTP 200.

