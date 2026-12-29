# The jar is NOT built here: the pipeline downloads the published artifact from
# Artifactory and passes it in, so the image contains exactly what was published.
FROM eclipse-temurin:21-jre

WORKDIR /app
COPY app.jar /app/app.jar

# OpenShift runs containers with a random UID in group 0: make files group-readable.
RUN chgrp -R 0 /app && chmod -R g=u /app
USER 1001

EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75", "-jar", "/app/app.jar"]
