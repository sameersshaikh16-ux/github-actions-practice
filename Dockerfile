# Stage 1: Build Java application
FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Runtime image
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=builder /app/target/github-actions-practice-1.0.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]
