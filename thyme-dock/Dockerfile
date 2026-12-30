# Stage 1: Build the application using JDK 27
FROM eclipse-temurin:27-jdk AS builder
WORKDIR /app

COPY mvnw .
COPY .mvn .mvn
COPY pom.xml .
RUN chmod +x mvnw && ./mvnw dependency:go-offline -B

COPY src src
RUN ./mvnw package -DskipTests -B

# Stage 2: Run the application using JRE 27
FROM eclipse-temurin:27-jre
WORKDIR /app

RUN groupadd -r spring && useradd -r -g spring spring
RUN apt-get update && apt-get install -y --no-install-recommends wget
USER spring:spring

COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]