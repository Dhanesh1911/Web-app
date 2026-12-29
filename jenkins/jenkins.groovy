pipeline {
    agent { label 'agent' }

    stages {
        stage('Build') {
            steps {
                echo 'Building the project...'
                sh 'date'
            }
        }
        stage('Test') {
            steps {
                echo 'Running tests...'
                sh 'uptime'
            }
        }
        stage('Deploy') {
            steps {
                echo 'Deploying...'
                sh 'pwd'
            }
        }
    }

    post {
        success {
            echo 'Pipeline succeeded!'
        }
        failure {
            echo 'Pipeline failed!'
        }
        always {
            echo 'This runs every time.'
        }
    }
}