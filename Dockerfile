# --------- Build Stage ---------
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

# Copy Java source
COPY HelloController.java .

# Compile the Java source file
RUN javac HelloController.java

# Package compiled classes (including inner classes) into an executable JAR
RUN jar cfe app.jar HelloController *.class

# --------- Run Stage ---------
FROM eclipse-temurin:17-jre
WORKDIR /app

# Copy the executable jar from the build stage
COPY --from=build /app/app.jar .

# Expose the port the app listens on
EXPOSE 8080

# Run the jar
ENTRYPOINT ["java", "-jar", "app.jar"]
