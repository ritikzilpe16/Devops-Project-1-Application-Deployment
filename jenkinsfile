pipeline {
    agent any

    environment {
        DOCKERHUB_USERNAME = 'ritikzilpe1630'
        DEV_IMAGE  = 'ritikzilpe1630/dev'
        PROD_IMAGE = 'ritikzilpe1630/prod'
    }

    stages {

        stage('Show Branch') {
            steps {
                echo "Building branch: ${env.BRANCH_NAME}"
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    if (env.BRANCH_NAME == 'dev') {
                        sh "docker build -t ${DEV_IMAGE}:latest ."
                    }
                    if (env.BRANCH_NAME == 'main') {
                        sh "docker build -t ${PROD_IMAGE}:latest ."
                    }
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    withCredentials([usernamePassword(
                        credentialsId: 'Docker_jenkins',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASS'
                    )]) {
                        sh 'echo $DOCKER_PASS | docker login -u $DOCKER_USER --password-stdin'

                        if (env.BRANCH_NAME == 'dev') {
                            sh "docker push ${DEV_IMAGE}:latest"
                        }
                        if (env.BRANCH_NAME == 'main') {
                            sh "docker push ${PROD_IMAGE}:latest"
                        }
                    }
                }
            }
        }
    }

    post {
        success {
            echo "Pipeline successful for ${env.BRANCH_NAME}"
        }
        failure {
            echo "Pipeline failed for ${env.BRANCH_NAME}"
        }
    }
}
