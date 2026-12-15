# Project-05: Java Habit Tracker — Execution Evidence

## Project Overview

A Java 21 Spring Boot application deployed to Kubernetes using an automated CI/CD and GitOps workflow.

Technology stack:
- Java 21 and Spring Boot 4.2.0
- Maven
- Git and GitHub
- Jenkins
- SonarQube
- Docker
- Trivy
- Docker Hub
- Helm
- Argo CD
- Kubernetes and Minikube

## Evidence Included

### Application and Maven
- Project structure and Java/Maven setup
- Maven clean test and package results
- Generated Spring Boot JAR
- REST API execution and HTTP 200 validation

### Docker
- Multi-stage Dockerfile
- Docker image build
- Running container
- Application API validation

### Jenkins CI Pipeline
- Jenkins installation and job configuration
- Jenkinsfile and GitHub integration
- Maven tests
- SonarQube analysis
- Docker image build
- Trivy security scanning

### SonarQube
- Jenkins SonarQube configuration
- HabitApp project dashboard
- Analysis results

### Trivy Security
- Initial vulnerability findings
- Spring Boot and runtime image remediation
- Final zero HIGH and CRITICAL vulnerability results

### Docker Hub and GitOps
- Docker Hub image publishing
- Jenkins Build #5 success
- Automated Helm values image-tag update
- GitHub GitOps commit

### Helm and Argo CD
- Helm chart configuration and validation
- Argo CD application configuration
- Automated synchronization
- Synced and Healthy application status

### Kubernetes and Minikube
- Habit Tracker deployment
- Two running application replicas
- ClusterIP service
- Rolling update and rollback validation
- Application logs and resource metrics
- REST API HTTP 200 validation

## Final Validation

- Jenkins Build #5: SUCCESS
- Trivy: zero HIGH and CRITICAL findings in the validated image
- Docker Hub publishing: completed through Jenkins pipeline
- GitOps update: pushed successfully to GitHub
- Argo CD: Synced and Healthy
- Kubernetes deployment: 2/2 replicas available
- Application API: HTTP 200
- Kubernetes CPU and memory metrics: available

## Screenshot Directory

Screenshots are maintained in:

`docs/Project05_Screenshots/`

The complete chronological screenshot collection contains 75 screenshots, numbered 01-67, documenting the application, Docker, Jenkins, SonarQube, Trivy, Docker Hub, Helm, Argo CD, GitOps and Kubernetes deployment milestones.

The additional evidence (screenshots 39-67) covers Minikube setup, Helm validation, Docker Hub publishing, Jenkins GitOps pipeline execution, Argo CD synchronization, Kubernetes operations, monitoring, rollback and final application validation.

See the [Screenshot Evidence Index](Project05_Screenshots/README.md) for the complete screenshot list.
