pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Install') {
            steps { sh 'pip install -r app/requirements.txt' }
        }
        stage('Test') {
            steps { sh 'cd app && pytest' }
        }
        stage('Build Image') {
            steps { sh 'docker build -t devops-starter:${BUILD_NUMBER} .' }
        }
        stage('Deploy') {
            steps { sh 'docker compose up -d --build' }
        }
    }
    post {
        success { echo 'Pipeline succeeded' }
        failure { echo 'Pipeline failed' }
    }
}
