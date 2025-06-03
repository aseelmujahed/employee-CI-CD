FROM openjdk:21
COPY target/*.jar app.jar
ENTRYPOINT ["java", "-jar", "/not-found.jar"]
# ENTRYPOINT ["java", "-jar", "/app.jar"]
