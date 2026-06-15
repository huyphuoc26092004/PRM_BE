# Build stage
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copy pom.xml và source code
COPY pom.xml .
COPY src ./src

# Build ứng dụng và bỏ qua test để tăng tốc độ build trên production
RUN mvn clean package -DskipTests

# Run stage
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# Copy file jar từ stage build
COPY --from=build /app/target/*.jar app.jar

# Mở port 8080
EXPOSE 8080

# Chạy app
ENTRYPOINT ["java", "-jar", "app.jar"]
