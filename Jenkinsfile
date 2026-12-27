pipeline {
    agent any

    options {
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }

    // [TRIGGER] Checks GitHub every 2 minutes. A webhook cannot reach Jenkins
    // because port 8080 is open to your IP address only.
    triggers {
        pollSCM('H/2 * * * *')
    }

    environment {
        IMAGE = 'inventory-api'
        CONTAINER = 'inventory-api'
    }

    stages {
        // [INSTALL STAGE]
        stage('Install Dependencies') {
            steps {
                sh 'npm ci'
            }
        }

        // [TEST STAGE] A failure here skips every later stage.
        stage('Test') {
            steps {
                sh 'npm test'
            }
        }

        // [BUILD STAGE]
        stage('Build Docker Image') {
            steps {
                sh 'docker build -t "$IMAGE:$BUILD_NUMBER" -t "$IMAGE:latest" .'
            }
        }

        // [DEPLOY STAGE] Jenkins runs on the same EC2 instance as the application.
        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f "$CONTAINER" || true
                    docker run -d --name "$CONTAINER" --restart unless-stopped -p 3000:3000 "$IMAGE:$BUILD_NUMBER"
                    curl --fail --silent --show-error --retry 10 --retry-delay 2 --retry-all-errors http://localhost:3000/health
                '''
            }
        }
    }

    post {
        success {
            echo "Build ${env.BUILD_NUMBER} tested and deployed."
        }
        failure {
            echo 'Pipeline failed. Stages after the failed stage did not run.'
        }
    }
}
