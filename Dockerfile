# Stage 1: Build the Spring Boot application
FROM maven:3.9.9-eclipse-temurin-21 AS build

WORKDIR /workspace

COPY pom.xml .
COPY src ./src

RUN mvn -B clean package

# Stage 2: Lightweight Java runtime
FROM eclipse-temurin:21-jre-jammy

WORKDIR /app

# Create a non-root application user
RUN groupadd --system app && \
    useradd --system --gid app --home-dir /app app

# Copy the executable JAR from the build stage
COPY --from=build --chown=app:app \
    /workspace/target/habit-tracker.jar app.jar

USER app

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
