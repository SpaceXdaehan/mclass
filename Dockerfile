# docker hub에서 jdk images를 가져와서 사용
FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY app.jar app.jar

EXPOSE 8081 

ENTRYPOINT ["java", "-jar", "app.jar"]