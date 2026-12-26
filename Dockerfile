# Stage 1: Build Java application
FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app

# Copy Maven configuration first
COPY pom.xml .

# Cache Maven dependencies between builds
RUN --mount=type=cache,target=/root/.m2 \
    mvn dependency:go-offline

# Copy application source code
COPY src ./src

# Build the application using cached dependencies
RUN --mount=type=cache,target=/root/.m2 \
    mvn package -DskipTests

# Stage 2: Runtime image
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=builder /app/target/github-actions-practice-1.0.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
