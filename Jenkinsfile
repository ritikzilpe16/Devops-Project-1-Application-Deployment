pipeline {
    agent any

    options {
        skipDefaultCheckout(true)
    }

    environment {
        DOCKERHUB_CRED = credentials('dockerhub-credentials-id')
        IMAGE_DEV = "ritikzilpe16/dev"
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: "dev",
                    url: 'https://github.com/ritikzilpe16/Devops-Project-1-Application-Deployment.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh '''
                docker build -t $IMAGE_DEV:latest .
                '''
            }
        }

        stage('Push Docker Image') {
            steps {
                sh '''
                docker login -u $DOCKERHUB_CRED_USR -p $DOCKERHUB_CRED_PSW
                docker push $IMAGE_DEV:latest
                '''
            }
        }

        stage('Deploy to EC2') {
            steps {
                sh '''
                docker stop reactapp || true
                docker rm reactapp || true
                docker run -d -p 80:80 --name reactapp $IMAGE_DEV:latest
                '''
            }
        }
    }
}

