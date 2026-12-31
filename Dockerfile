# syntax=docker/dockerfile:1

# --- Etapa de Construcción ---
FROM eclipse-temurin:25-jdk-noble AS build
WORKDIR /app

# Copia primero los archivos de configuración de Gradle para aprovechar la caché de capas
COPY gradlew .
COPY gradle ./gradle
COPY settings.gradle* build.gradle* ./
RUN chmod +x gradlew && ./gradlew --no-daemon dependencies > /dev/null

# Copia el código fuente y construye el JAR
COPY src ./src
RUN ./gradlew --no-daemon bootJar -x test

# Extrae el JAR ejecutable en capas (mejora el tiempo de inicio y el uso de caché)
RUN cp "$(ls build/libs/*.jar | grep -v -- '-plain\.jar$' | head -1)" app.jar && \
    java -Djarmode=tools -jar app.jar extract --layers --launcher --destination extracted

# --- Etapa de Ejecución ---
FROM gcr.io/distroless/base-debian12:nonroot
ENV JAVA_HOME=/opt/java
ENV PATH="$JAVA_HOME/bin:$PATH"

# Copia las capas extraídas del JAR
COPY --from=build --chown=65532:65532 /app/extracted/dependencies/ ./
COPY --from=build --chown=65532:65532 /app/extracted/spring-boot-loader/ ./
COPY --from=build --chown=65532:65532 /app/extracted/snapshot-dependencies/ ./
COPY --from=build --chown=65532:65532 /app/extracted/application/ ./

USER nonroot
# Limita el uso de memoria de la JVM al 75% de la memoria del contenedor
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75.0 -XX:+ExitOnOutOfMemoryError"
EXPOSE 8080

ENTRYPOINT ["java", "org.springframework.boot.loader.launch.JarLauncher"]