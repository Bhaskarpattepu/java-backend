# Use OpenJDK 17 as base image
FROM eclipse-temurin:17-jdk-jammy

# Set working directory
WORKDIR /app

# Copy the built jar into container
COPY target/backend-0.0.1-SNAPSHOT.jar app.jar

# Expose port 9090
EXPOSE 9090

# Run the jar
ENTRYPOINT ["java","-jar","app.jar"]
