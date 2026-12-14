# Habit Tracker — Java CI/CD Pipeline on Jenkins

A Spring Boot REST API and dashboard for tracking daily and weekly habits, integrated with a production-style CI/CD pipeline using Jenkins, Maven, SonarQube, Docker and Trivy.

This project demonstrates automated testing, code quality analysis, containerization and vulnerability scanning.

## Project Overview

- **Application:** Habit Tracker
- **Language:** Java 21
- **Framework:** Spring Boot 4.2.0
- **Build Tool:** Maven
- **CI/CD:** Jenkins
- **Code Quality:** SonarQube
- **Containerization:** Docker
- **Security Scanning:** Trivy
- **Repository:** [HabitApp](https://github.com/Bruslee123/HabitApp)

## Architecture

```text
       Developer
           |
           v
       GitHub
           |
           v
        Jenkins
           |
           v
     Maven Test
           |
           v
     SonarQube
           |
           v
      Docker Build
           |
           v
     Trivy Scan
           |
           v
    Build Validation
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Application development |
| Spring Boot 4.2.0 | REST API framework |
| Maven | Build and dependency management |
| Git and GitHub | Source code management |
| Jenkins | CI/CD automation |
| SonarQube | Code quality analysis |
| Docker | Containerization |
| Trivy | Container vulnerability scanning |
| Ubuntu 22.04 | Docker runtime base image |

## Application Features

- Create and manage habits.
- Track daily and weekly habits.
- Mark habits as completed.
- Activate or deactivate habits.
- View completion statistics and streaks.
- Access the REST API and web dashboard.

**Storage:** The application uses an in-memory `ConcurrentHashMap`. No external database is configured. Habit data is cleared when the application process restarts.

## Project Structure

```text
HabitApp/
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   └── test/
├── screenshots/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── Jenkinsfile
├── pom.xml
└── README.md
```

## Local Build and Execution

### Prerequisites

- JDK 21
- Maven 3.6+
- Docker
- Git

Verify Java and Maven:

```bash
java -version
mvn -version
```

### Build and test

```bash
mvn clean test
```

Package the application:

```bash
mvn clean package
```

Run the application:

```bash
java -jar target/habit-tracker.jar
```

Open the dashboard:

`http://localhost:8080`

## REST API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/habits` | List all habits |
| GET | `/api/habits/{id}` | Get a habit |
| POST | `/api/habits` | Create a habit |
| PUT | `/api/habits/{id}` | Update a habit |
| DELETE | `/api/habits/{id}` | Delete a habit |
| PATCH | `/api/habits/{id}/active` | Activate/deactivate |
| POST | `/api/habits/{id}/complete` | Mark completion |
| DELETE | `/api/habits/{id}/complete` | Remove completion |
| GET | `/api/habits/{id}/stats` | View habit statistics |

Example API request:

```bash
curl -i http://localhost:8080/api/habits
```

## Docker Implementation

The application uses a multi-stage Dockerfile.

**Build stage**
- Uses Maven with Eclipse Temurin JDK 21.
- Compiles and packages the Spring Boot application.

**Runtime stage**
- Uses Eclipse Temurin Java 21 JRE on Ubuntu 22.04.
- Applies available Ubuntu security updates.
- Runs the application as a non-root user.
- Exposes port 8080.

Build the Docker image:

```bash
docker build -t habit-tracker:1.0 .
```

Run the container:

```bash
docker run -d \
  --name habit-tracker-container \
  -p 18081:8080 \
  habit-tracker:1.0
```

Validate the API:

```bash
curl -i http://localhost:18081/api/habits
```

## Jenkins CI/CD Pipeline

The project uses a Jenkins Pipeline defined in the `Jenkinsfile`.

### Pipeline stages

1. **Checkout:** Retrieves source code from the GitHub repository.
2. **Maven Test:** Executes `mvn clean test`.
3. **SonarQube Analysis:** Performs automated code quality analysis.
4. **Docker Build:** Builds the application container image.
5. **Trivy Security Scan:** Scans the image for HIGH and CRITICAL vulnerabilities.

The pipeline uses a Jenkins-managed SonarQube server configuration and securely stored authentication credentials.

### Jenkins configuration

- Job name: `HabitApp-CI-CD`
- Pipeline type: Pipeline script from SCM
- SCM: Git
- Repository: `https://github.com/Bruslee123/HabitApp.git`
- Branch: `main`
- Pipeline script: `Jenkinsfile`

## SonarQube Code Quality

SonarQube is integrated into Jenkins to analyze the Java application.

Project details:

- Project name: HabitApp
- Project key: HabitApp
- Analysis executed through Maven.
- Results are available in the SonarQube dashboard.

## Trivy Security Scanning

Trivy scans the Docker image for HIGH and CRITICAL vulnerabilities.

Command used:

```bash
trivy image \
  --severity HIGH,CRITICAL \
  --exit-code 1 \
  habit-tracker:5
```

The `--exit-code 1` option makes the pipeline fail when findings at the selected severity levels are detected.

### Security remediation

During the initial scan, vulnerabilities were identified in:
- Ubuntu operating system packages.
- Jackson libraries.
- Apache Tomcat.
- Spring Framework.

Remediation included:
- Updating Ubuntu runtime packages.
- Upgrading Spring Boot to 4.2.0.
- Rebuilding the Docker image without cache.
- Re-running Trivy scans.

### Final security scan results

| Component | Findings |
|---|---:|
| Ubuntu 22.04 | 0 |
| Java application JAR | 0 |
| HIGH | 0 |
| CRITICAL | 0 |

**Final Jenkins Build #4:** SUCCESS

The final Trivy scan reported zero HIGH and zero CRITICAL vulnerabilities for both the operating system and Java application dependencies.

## Validation Results

| Validation | Result |
|---|---|
| Maven clean test | SUCCESS |
| Docker image build | SUCCESS |
| Docker container startup | SUCCESS |
| REST API response | HTTP 200 |
| SonarQube analysis | SUCCESS |
| Trivy security scan | 0 HIGH / 0 CRITICAL |
| Jenkins Build #4 | SUCCESS |

## Screenshots and Evidence

Project execution screenshots are maintained in the project evidence collection.

Evidence includes:

- GitHub repository and project structure.
- Java and Maven setup.
- Maven build and test results.
- Dockerfile and Docker image build.
- Running container and API validation.
- Jenkins pipeline configuration and successful builds.
- SonarQube project analysis.
- Trivy installation and security scan results.
- Final Jenkins Build #4 success.

## Important Notes

- The application currently uses in-memory storage and does not persist data across restarts.
- SonarQube credentials should be stored in Jenkins Credentials, never committed to Git.
- Trivy security scanning is configured to block builds when HIGH or CRITICAL vulnerabilities are detected.
- Security scan results depend on the vulnerability database and image/dependency versions at scan time.

## Author

**Project:** Habit Tracker — Java CI/CD Pipeline

**GitHub:** https://github.com/Bruslee123/HabitApp

**Project Focus:** Java, Spring Boot, Maven, Jenkins, SonarQube, Docker and Trivy.
