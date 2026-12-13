
pipeline {
    agent any

    stages {
        stage('Preparation') {
            steps {
                checkout scm
                script {
                    env.COMMIT_ID = sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()
                }
            }
        }

        stage('Image Build and Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker build -t "$DOCKER_USER/queue:$COMMIT_ID" .
                        docker push "$DOCKER_USER/queue:$COMMIT_ID"
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                withEnv(["KUBECONFIG=/var/jenkins_home/kube/config"]) {
                    sh '''
                        kubectl set image deployment/queue queue=idrissakeitaa/queue:$COMMIT_ID -n default
                        kubectl rollout status deployment/queue -n default
                    '''
                }
            }
        }
    }
}
1~yu_hj
yjhjhtdfcgfrhtjnytgjnyhgykj,ytgytgh
pipeline {
    agent any

    stages {
        stage('Preparation') {
            steps {
                checkout scm
                script {
                    env.COMMIT_ID = sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()
                }
            }
        }

        stage('Image Build and Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker build -t "$DOCKER_USER/queue:$COMMIT_ID" .
                        docker push "$DOCKER_USER/queue:$COMMIT_ID"
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                withEnv(["KUBECONFIG=/var/jenkins_home/kube/config"]) {
                    sh '''
                        kubectl set image deployment/queue queue=idrissakeitaa/queue:$COMMIT_ID -n default
                        kubectl rollout status deployment/queue -n default
                    '''
                }
            }
        }
    }
}
1~szffffff
pipeline {
    agent any

    stages {
        stage('Preparation') {
            steps {
                checkout scm
                script {
                    env.COMMIT_ID = sh(
                        script: 'git rev-parse --short HEAD',
                        returnStdout: true
                    ).trim()
                }
            }
        }

        stage('Image Build and Push') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker build -t "$DOCKER_USER/queue:$COMMIT_ID" .
                        docker push "$DOCKER_USER/queue:$COMMIT_ID"
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                withEnv(["KUBECONFIG=/var/jenkins_home/kube/config"]) {
                    sh '''
                        kubectl set image deployment/queue queue=idrissakeitaa/queue:$COMMIT_ID -n default
                        kubectl rollout status deployment/queue -n default
                    '''
                }
            }
        }
    }
}
