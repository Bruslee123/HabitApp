# Habit Tracker — Java CI/CD and GitOps Deployment on Kubernetes

A Java 21 Spring Boot application demonstrating an automated CI/CD and GitOps deployment workflow using Jenkins, Maven, SonarQube, Docker, Trivy, Docker Hub, Helm, Argo CD and Kubernetes.

The project automates application testing, code analysis, container image creation, security scanning, image publishing and Kubernetes deployment through GitOps.

## Project Overview

| Item | Details |
|---|---|
| Application | Habit Tracker |
| Language | Java 21 |
| Framework | Spring Boot 4.2.0 |
| Build Tool | Maven |
| Source Control | Git and GitHub |
| CI/CD | Jenkins |
| Code Analysis | SonarQube |
| Containerization | Docker |
| Security Scanning | Trivy |
| Image Registry | Docker Hub |
| Kubernetes Packaging | Helm |
| GitOps | Argo CD |
| Kubernetes Environment | Minikube |
| Application Port | 8080 |

**GitHub Repository:** https://github.com/Bruslee123/HabitApp

## Architecture

```text
                 Developer
                     |
                     v
               GitHub Repository
                     |
                     v
                   Jenkins
                     |
          +----------+-----------+
          |          |           |
          v          v           v
       Maven      SonarQube    Docker Build
       Tests      Analysis         |
                                   v
                              Trivy Scan
                                   |
                                   v
                              Docker Hub
                                   |
                                   v
                         Jenkins GitOps Update
                                   |
                                   v
                      Update Helm values.yaml
                         in GitHub main branch
                                   |
                                   v
                                 Argo CD
                                   |
                            Automatic Sync
                                   |
                                   v
                             Helm Chart
                                   |
                                   v
                            Minikube Cluster
                                   |
                                   v
                         Kubernetes Deployment
                              2 Replicas
                                   |
                                   v
                           Habit Tracker API
```

**GitOps principle:** Jenkins builds and publishes the application image, then updates the Helm image tag in GitHub. Argo CD monitors the repository and automatically synchronizes the desired application state to Kubernetes. Jenkins does not directly deploy the application using kubectl.

## Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Application development |
| Spring Boot | REST API framework |
| Maven | Build and dependency management |
| Git and GitHub | Source code and GitOps configuration |
| Jenkins | CI/CD automation |
| SonarQube | Static code analysis |
| Docker | Container image creation |
| Trivy | Container vulnerability scanning |
| Docker Hub | Container image registry |
| Helm | Kubernetes package management |
| Argo CD | GitOps continuous delivery |
| Minikube | Local Kubernetes cluster |
| kubectl | Kubernetes administration |

## Application Features

- Create and manage habits.
- Track daily and weekly habits.
- Mark habits as completed.
- Activate or deactivate habits.
- View completion statistics and streaks.
- Access the Habit Tracker REST API.

**Storage:** The application uses an in-memory `ConcurrentHashMap`. No external database is configured. Habit data is lost when the application process restarts, and replicas do not share application state.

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

Test the API locally:

```bash
curl -i http://localhost:8080/api/habits
```

## Project Structure

```text
HabitApp/
├── src/
│   ├── main/
│   │   ├── java/
│   │   └── resources/
│   └── test/
├── deploy/
│   ├── argocd/
│   │   └── application.yaml
│   └── helm/
│       └── habit-tracker/
│           ├── templates/
│           ├── Chart.yaml
│           └── values.yaml
├── docs/
│   ├── Project05_Evidence.md
│   └── Project05_Screenshots/
├── Dockerfile
├── .dockerignore
├── Jenkinsfile
├── pom.xml
└── README.md
```

## Local Build and Execution

### Prerequisites

- JDK 21
- Maven
- Docker
- Git

Verify the installed versions:

```bash
java -version
mvn -version
docker --version
git --version
```

Run tests:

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

Test the API:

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

Build the image:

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

Validate the application:

```bash
curl -i http://localhost:18081/api/habits
```

## Jenkins CI/CD Pipeline

The Jenkins pipeline is defined in the `Jenkinsfile`.

### Pipeline stages

1. **Checkout:** Retrieves application source code from GitHub.
2. **Maven Test:** Runs `mvn clean test`.
3. **SonarQube Analysis:** Performs static code analysis.
4. **Docker Build:** Builds the application container image.
5. **Trivy Security Scan:** Scans the image for HIGH and CRITICAL vulnerabilities.
6. **Docker Hub Push:** Authenticates securely and publishes the versioned image.
7. **GitOps Update:** Updates the Helm image tag in `values.yaml` and pushes the change to GitHub.

### Jenkins configuration

- Job: `HabitApp-CI-CD`
- Pipeline type: Pipeline script from SCM
- SCM: Git
- Repository: `https://github.com/Bruslee123/HabitApp.git`
- Branch: `main`
- Pipeline script: `Jenkinsfile`

Jenkins credentials are stored in Jenkins Credentials. Passwords, access tokens and other secrets are not committed to GitHub.

## SonarQube Code Quality

SonarQube is integrated into Jenkins through the Maven analysis stage.

Project details:

- Project name: HabitApp
- Project key: HabitApp
- Analysis executed through Maven.
- Results available in the SonarQube dashboard.

## Trivy Security Scanning

Trivy scans the Docker image for HIGH and CRITICAL vulnerabilities.

Example command:

```bash
trivy image \
  --severity HIGH,CRITICAL \
  --exit-code 1 \
  habit-tracker:5
```

The `--exit-code 1` option makes the pipeline fail when vulnerabilities at the selected severity levels are detected.

### Security remediation

Initial scans identified vulnerabilities in operating system packages and Java dependencies.

Remediation included:

- Updating Ubuntu runtime packages.
- Upgrading Spring Boot to 4.2.0.
- Rebuilding the Docker image.
- Re-running Trivy security scans.

The validated final image reported zero HIGH and zero CRITICAL findings in the operating system and Java application scan results.

Security results depend on the vulnerability database and image/dependency versions at scan time.

## Docker Hub Image Publishing

Jenkins publishes the application image to Docker Hub.

Repository:

`udaybrus123/habit-tracker`

The Jenkins pipeline uses versioned image tags, including:

`jenkins-5-ci`

The image tag is then used by the Helm deployment configuration.

## Helm Kubernetes Deployment

The Helm chart is located at:

`deploy/helm/habit-tracker`

It manages:

- Kubernetes Deployment
- ClusterIP Service
- ConfigMap
- Replica count
- Container image and tag
- Readiness and liveness probes
- CPU and memory requests and limits
- Rolling update configuration

Validate the Helm chart:

```bash
helm lint deploy/helm/habit-tracker
```

Render Kubernetes manifests:

```bash
helm template habit-tracker deploy/helm/habit-tracker
```

The deployed application uses two replicas and listens on port 8080.

## Argo CD GitOps

Argo CD continuously monitors the GitHub repository and deploys the Helm chart.

Application manifest:

`deploy/argocd/application.yaml`

Configuration includes:

- GitHub repository as the source.
- `main` branch as the target revision.
- Helm chart path: `deploy/helm/habit-tracker`.
- Kubernetes namespace: `habitapp`.
- Automated synchronization.
- Pruning of removed resources.
- Self-healing of application state.
- Automatic namespace creation.

Jenkins updates the Helm image tag in GitHub. Argo CD detects the Git change and synchronizes the deployment.

## Kubernetes Deployment on Minikube

The project uses Minikube as its local Kubernetes environment. AWS EKS is not used for this deployment.

Useful commands:

```bash
minikube status

kubectl get nodes

kubectl get pods -n habitapp

kubectl get deployment -n habitapp

kubectl get svc -n habitapp
```

Check Argo CD application status:

```bash
kubectl get application habit-tracker -n argocd
```

Check rollout:

```bash
kubectl rollout status deployment/habit-tracker -n habitapp
```

Check resource utilization:

```bash
kubectl top pods -n habitapp
```

## Application Validation

Forward the Kubernetes service to a local port:

```bash
kubectl port-forward svc/habit-tracker -n habitapp 18082:8080
```

In another terminal:

```bash
curl -i http://localhost:18082/api/habits
```

The validated API response returned HTTP 200.

## Rolling Update and Rollback

The project verifies Kubernetes rolling update and GitOps rollback behavior.

- Updated Helm image tags are committed to GitHub.
- Argo CD detects and synchronizes the change.
- Kubernetes performs the deployment rollout.
- A Git revert restores the previous desired configuration.
- Argo CD reconciles the cluster to the reverted Git state.

## Final Project Validation

The completed Jenkins Build #5 and Kubernetes deployment were validated.

| Validation | Result |
|---|---|
| Maven tests | SUCCESS |
| SonarQube analysis | Executed |
| Docker image build | SUCCESS |
| Trivy HIGH/CRITICAL findings in validated image | 0 |
| Docker Hub publishing | SUCCESS |
| GitOps Helm values update | SUCCESS |
| GitHub push | SUCCESS |
| Argo CD synchronization | Synced |
| Argo CD health | Healthy |
| Kubernetes deployment | 2/2 Ready |
| Application pods | 2 Running, 1/1 |
| Service | ClusterIP, port 8080 |
| REST API | HTTP 200 |
| CPU and memory metrics | Available |
| Rolling update and rollback | Verified |

## Screenshots and Evidence

Project execution evidence is maintained in:

`docs/Project05_Screenshots/`

The evidence document is:

`docs/Project05_Evidence.md`

The screenshot collection covers application development, Maven, Docker, Jenkins, SonarQube, Trivy, Docker Hub, GitOps, Helm, Argo CD and Kubernetes validation.

## Important Notes

- Application data is stored in memory and is not persistent.
- The two replicas do not share application state.
- The Kubernetes environment is Minikube running locally.
- Jenkins updates Git configuration; Argo CD handles Kubernetes deployment.
- Jenkins secrets are stored securely in Jenkins Credentials.
- Trivy findings can change as vulnerability databases and dependencies are updated.
- The project demonstrates a local Kubernetes GitOps workflow, not a production AWS EKS deployment.

## Author

**Project:** Habit Tracker — Java CI/CD and GitOps Deployment

**GitHub:** https://github.com/Bruslee123/HabitApp

**Focus:** Java, Spring Boot, Maven, Jenkins, SonarQube, Docker, Trivy, Helm, Argo CD and Kubernetes.
