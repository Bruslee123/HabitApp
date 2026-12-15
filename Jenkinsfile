pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        APP_IMAGE = 'habit-tracker'
        DOCKERHUB_IMAGE = 'udaybrus123/habit-tracker'
        IMAGE_TAG = "jenkins-${BUILD_NUMBER}-ci"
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

        stage('Docker Hub Push') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKERHUB_USER',
                        passwordVariable: 'DOCKERHUB_TOKEN'
                    )
                ]) {
                    sh '''
                        set +x
                        docker tag ${APP_IMAGE}:${BUILD_NUMBER} \
                          ${DOCKERHUB_IMAGE}:${IMAGE_TAG}

                        echo "$DOCKERHUB_TOKEN" | docker login \
                          --username "$DOCKERHUB_USER" \
                          --password-stdin

                        docker push ${DOCKERHUB_IMAGE}:${IMAGE_TAG}
                        docker logout
                    '''
                }
            }
        }

        stage('GitOps Update') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'github-credentials',
                        usernameVariable: 'GIT_USERNAME',
                        passwordVariable: 'GIT_PASSWORD'
                    )
                ]) {
                    sh '''
                        set +x

                        git config user.name "Jenkins CI"
                        git config user.email "jenkins-ci@users.noreply.github.com"

                        sed -i "s|^  tag:.*|  tag: \"${IMAGE_TAG}\"|" \
                          deploy/helm/habit-tracker/values.yaml

                        git add deploy/helm/habit-tracker/values.yaml

                        if git diff --cached --quiet; then
                            echo "No Helm values changes detected."
                        else
                            git commit -m "ci: update Habit Tracker image to ${IMAGE_TAG}"
                        fi

                        ASKPASS=$(mktemp)
                        trap 'rm -f "$ASKPASS"' EXIT

                        cat > "$ASKPASS" <<'ASKPASS_EOF'
#!/bin/sh
case "$1" in
    *Username*) printf '%s\n' "$GIT_USERNAME" ;;
    *Password*) printf '%s\n' "$GIT_PASSWORD" ;;
    *) exit 1 ;;
esac
ASKPASS_EOF

                        chmod 700 "$ASKPASS"

                        GIT_ASKPASS="$ASKPASS" \
                        GIT_TERMINAL_PROMPT=0 \
                        git push https://github.com/Bruslee123/HabitApp.git HEAD:main
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Habit Tracker CI/CD and GitOps pipeline completed successfully!'
            echo 'Argo CD will automatically deploy the updated Helm image.'
        }
        failure {
            echo 'Pipeline failed. Check the stage logs.'
        }
        always {
            echo 'Habit Tracker pipeline execution finished.'
        }
    }
}
