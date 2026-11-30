
pipeline {
    agent any

    environment {
        DOCKERHUB_CREDENTIALS = 'dockerhub-credentials'
        DOCKERHUB_USERNAME = 'YOUR_DOCKERHUB_USERNAME'
        IMAGE_NAME = 'poster-app'
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {

        // Stage 1: Checkout source code from GitHub
        stage('Checkout') {
            steps {
                echo 'Cloning source code from GitHub...'

                git branch: 'main',
                    url: 'https://github.com/sayyadazimhub/poster.git'
            }
        }

        // Stage 2: Build Docker image
        stage('Build Docker Image') {
            steps {
                echo 'Building Docker image...'

                sh '''
                    docker build \
                        -t $DOCKERHUB_USERNAME/$IMAGE_NAME:$IMAGE_TAG .
                '''
            }
        }

        // Stage 3: Push image to Docker Hub
        stage('Push to Docker Hub') {
            steps {
                echo 'Pushing image to Docker Hub...'

                withCredentials([usernamePassword(
                    credentialsId: DOCKERHUB_CREDENTIALS,
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login \
                            -u "$DOCKER_USER" --password-stdin

                        docker push $DOCKERHUB_USERNAME/$IMAGE_NAME:$IMAGE_TAG

                        docker logout
                    '''
                }
            }
        }

        // Stage 4: Deploy using Docker Compose
        stage('Deploy') {
            steps {
                echo 'Deploying application using Docker Compose...'

                sh '''
                    export IMAGE_TAG=$BUILD_NUMBER

                    # Stop and remove previous container
                    docker compose down

                    # Pull newly built image
                    docker compose pull

                    # Start the new container
                    docker compose up -d
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'CI/CD Pipeline failed. Check the console output.'
        }
    }
}
