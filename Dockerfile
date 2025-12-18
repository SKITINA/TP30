FROM openjdk:17-jdk-slim

WORKDIR /app

# Copier le fichier JAR généré par Maven
COPY target/tp30-0.0.1-SNAPSHOT.jar app.jar

# Exposer le port 8282
EXPOSE 8282

# Commande pour lancer l'application
ENTRYPOINT ["java", "-jar", "app.jar"]

