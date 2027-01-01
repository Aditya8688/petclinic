FROM tomcat:jre25-temurin-noble

RUN mkdir app

COPY target/*.jar app/app.jar

EXPOSE 8080

CMD ["java","-jar","app.jar"]
