# ---------- STAGE 1: compilar con Gradle (JDK 21, el usado en el desarrollo) ----------
FROM gradle:9.8.2-jdk21 AS build
WORKDIR /app
COPY . .
RUN gradle bootWar --no-daemon

# ---------- STAGE 2: ejecutar con OpenJDK 21 ----------
FROM openjdk:21-ea-jdk-slim
WORKDIR /app
# Nombre = rootProject.name (settings.gradle) + "-" + version (build.gradle) + ".war"
COPY --from=build /app/build/libs/discografia-1.war app.war
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.war"]
