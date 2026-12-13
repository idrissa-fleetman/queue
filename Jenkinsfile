
pipeline {
    agent any

    stages {
        stage('Preparation') {
            steps {
                checkout scm
                sh 'git rev-parse --short HEAD > commit_id'
                script {
                    env.COMMIT_ID = readFile('commit_id').trim()
                }
            }
        }

        stage('Image Build') {
            steps {
                echo "Building docker image..."
                sh "docker build -t idrissakeitaa/queue:${COMMIT_ID} ./"
                echo "Build complete"
                sh "docker push idrissakeitaa/queue:${COMMIT_ID}"
                echo "Push complete"
            }
        }

        stage('Deploy') {
            steps {
                echo "Deploying to Kubernetes"
                sh "kubectl get all"
                echo "Deployment stage reached"
            }
        }
    }
}
