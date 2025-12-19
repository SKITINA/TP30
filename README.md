# TP30 - Pipeline CI/CD avec Jenkins, Spring Boot et Docker

Ce projet met en place un pipeline CI/CD complet pour un projet Spring Boot utilisant Jenkins, Maven et Docker.

## 📋 Description

Ce TP permet de :
- Installer et configurer Jenkins sur Windows
- Configurer Maven dans Jenkins
- Créer un Pipeline Jenkins pour un projet Spring Boot + Docker
- Exposer Jenkins local à Internet avec ngrok
- Mettre en place un webhook GitHub déclenchant automatiquement le pipeline

## 🛠️ Technologies utilisées

- **Java 17**
- **Spring Boot 3.2.0**
- **Maven**
- **Docker**
- **Jenkins**
- **ngrok**

## 📦 Prérequis

- Windows 10/11
- Java JDK 17 installé
- Git installé
- Docker Desktop installé et démarré
- Compte GitHub
- Accès Internet

## 🚀 Installation locale

### 1. Cloner le projet

```bash
git clone <votre-repo-github>
cd TP30
```

### 2. Build et test local

```bash
mvn clean install
```

### 3. Lancer l'application

```bash
mvn spring-boot:run
```

L'application sera accessible sur : http://localhost:8282

### 4. Tester l'endpoint

```bash
curl http://localhost:8282
```

Réponse attendue : `Hello from New Test :)`

## 🐳 Docker

### Build de l'image Docker

```bash
docker build -t tp30-app .
```

### Lancer le conteneur

```bash
docker run --name test-pos -d -p 8585:8282 tp30-app
```

L'application sera accessible sur : http://localhost:8585

### Arrêter et supprimer le conteneur

```bash
docker stop test-pos
docker rm test-pos
```

## 🔧 Configuration Jenkins

### Pipeline Jenkins (script)

Le pipeline Jenkins suivant peut être utilisé dans la configuration du job :

```groovy
pipeline {
    agent any
    tools {
        maven 'maven'
    }

    stages {
        stage('Git Clone') {
            steps {
                script {
                    checkout([$class: 'GitSCM',
                        branches: [[name: 'main']],
                        userRemoteConfigs: [[url: 'https://github.com/VOTRE_USERNAME/VOTRE_REPO.git']]
                    ])
                }
            }
        }

        stage('Build') {
            steps {
                bat 'mvn clean install'
            }
        }

        stage('Create Docker Image') {
            steps {
                bat 'docker build -t tp30-app .'
            }
        }

        stage('Run') {
            steps {
                script {
                    bat 'docker rm -f test-pos || true'
                    bat 'docker run --name test-pos -d -p 8585:8282 tp30-app'
                }
            }
        }
    }
}
```

**Note** : Adapter l'URL Git et le nom de l'image Docker selon vos besoins.

## 📝 Structure du projet

```
TP30/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/tp30/
│   │   │       ├── Tp30Application.java
│   │   │       └── controller/
│   │   │           └── HelloController.java
│   │   └── resources/
│   │       └── application.properties
│   └── test/
│       └── java/
│           └── com/example/tp30/
│               └── Tp30ApplicationTests.java
├── Dockerfile
├── pom.xml
└── README.md
```

## 🔗 Configuration ngrok et Webhook GitHub

### 1. Installation ngrok

1. Télécharger ngrok depuis https://ngrok.com/download
2. Extraire dans `C:\ngrok`
3. Ajouter `C:\ngrok` au PATH (optionnel)
4. Configurer l'authtoken : `ngrok config add-authtoken <VOTRE_TOKEN>`

### 2. Créer le tunnel

```bash
ngrok http 8080
```

Noter l'URL HTTPS générée (ex: `https://xxxx-xxx-xxx-xxx.ngrok-free.app`)

### 3. Configurer le webhook GitHub

1. Aller dans votre repo GitHub → Settings → Webhooks
2. Cliquer sur "Add webhook"
3. Remplir :
   - **Payload URL** : `https://<url-ngrok>/github-webhook/`
   - **Content type** : `application/json`
   - **Events** : "Just the push event"
   - **Active** : coché
4. Enregistrer

### 4. Configurer Jenkins

1. Installer le plugin "GitHub Integration Plugin"
2. Dans Manage Jenkins → System, configurer l'URL Jenkins publiée (URL ngrok)
3. Dans le job Pipeline, cocher "GitHub hook trigger for GITScm polling"

## ✅ Tests

Les tests peuvent être exécutés avec :

```bash
mvn test
```

## 📚 Ressources

- [Documentation Spring Boot](https://spring.io/projects/spring-boot)
- [Documentation Jenkins](https://www.jenkins.io/doc/)
- [Documentation ngrok](https://ngrok.com/docs)
- [Documentation Docker](https://docs.docker.com/)

## 👤 Auteur

Projet créé dans le cadre du TP30 - CI/CD avec Jenkins

# TP30
