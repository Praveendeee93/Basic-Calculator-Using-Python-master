
pipeline {
    agent any

    stages {

        stage('Git Checkout') {
            steps {
                echo 'Getting Python source code from GitHub'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image'
                sh 'docker build -t basic-calculator:latest .'
            }
        }

        stage('Stop Old Container') {
            steps {
                echo 'Removing previous application container'
                sh 'docker rm -f basic-calculator || true'
            }
        }

        stage('Deploy Container') {
            steps {
                echo 'Deploying Python calculator'
                sh '''
                    docker run -d \
                    --name basic-calculator \
                    --restart unless-stopped \
                    -p 8501:8501 \
                    basic-calculator:latest
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'docker ps'
                echo 'Deployment completed'
            }
        }
    }
}

