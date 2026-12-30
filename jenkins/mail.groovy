pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                sh 'exit 1'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
            }
        }
    }

    post {
        success {
            echo 'Pipeline succeeded!'
        }
        failure {
            emailext(
                to: 'you@gmail.com',
                subject: "Build failed: ${env.JOB_NAME} #${env.BUILD_NUMBER}",
                body: "The build failed. Check it here: ${env.BUILD_URL}"
            )
        }
        always {
            echo 'This runs every time.'
        }
    }
}