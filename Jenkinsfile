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

