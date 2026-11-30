FROM gradle:9.8.2-jdk27 AS build
WORKDIR /app
COPY . .
RUN gradle clean bootJar

FROM openjdk:27-jdk-slim
WORKDIR /app
COPY --from=build /app/build/libs/discografia-1.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
