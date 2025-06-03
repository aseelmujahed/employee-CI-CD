FROM openjdk:21
COPY target/*.war app.jar
ENTRYPOINT ["java", "-jar", "/app.jar"]
