pipeline {
    agent any

    options {
        timestamps()
    }

    environment {
        APP_IMAGE = 'habit-tracker'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Maven Test') {
            steps {
                sh 'mvn clean test'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh '''
                        mvn sonar:sonar \
                          -Dsonar.projectKey=HabitApp \
                          -Dsonar.projectName=HabitApp
                    '''
                }
            }
        }

        stage('Docker Build') {
            steps {
                sh '''
                    docker build -t ${APP_IMAGE}:${BUILD_NUMBER} .
                    docker images ${APP_IMAGE}
                '''
            }
        }

        stage('Trivy Security Scan') {
            steps {
                sh '''
                    trivy image \
                      --severity HIGH,CRITICAL \
                      --exit-code 1 \
                      ${APP_IMAGE}:${BUILD_NUMBER}
                '''
            }
        }
    }

    post {
        success {
            echo 'Habit Tracker CI pipeline completed successfully!'
        }
        failure {
            echo 'Habit Tracker CI pipeline failed. Check the stage logs.'
        }
        always {
            echo 'Habit Tracker pipeline execution finished.'
        }
    }
}
