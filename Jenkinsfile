pipeline {
    agent any

    environment {
        DOCKERHUB_CRED = credentials('dockerhub-credentials-id')
        IMAGE_DEV = "ritikzilpe1630/dev"
        IMAGE_PROD = "ritikzilpe1630/prod"
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: "${env.BRANCH_NAME}", url: 'https://github.com/ritikzilpe16/Devops-Project-1-Application-Deployment.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    if (env.BRANCH_NAME == 'dev') {
                        sh 'docker build -t $IMAGE_DEV:latest .'
                    } else if (env.BRANCH_NAME == 'main' || env.BRANCH_NAME == 'master') {
                        sh 'docker build -t $IMAGE_PROD:latest .'
                    }
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    sh 'docker login -u $DOCKERHUB_CRED_USR -p $DOCKERHUB_CRED_PSW'
                    if (env.BRANCH_NAME == 'dev') {
                        sh 'docker push $IMAGE_DEV:latest'
                    } else if (env.BRANCH_NAME == 'main' || env.BRANCH_NAME == 'master') {
                        sh 'docker push $IMAGE_PROD:latest'
                    }
                }
            }
        }

        stage('Deploy to EC2') {
            steps {
                script {
                    sh '''
                    docker stop reactapp || true
                    docker rm reactapp || true
                    if [ "$BRANCH_NAME" == "dev" ]; then
                        docker run -d -p 80:80 --name reactapp $IMAGE_DEV:latest
                    else
                        docker run -d -p 80:80 --name reactapp $IMAGE_PROD:latest
                    fi
                    '''
                }
            }
        }
    }
}
