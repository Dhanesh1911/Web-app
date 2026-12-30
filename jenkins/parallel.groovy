pipeline {
    agent any

    stages {
        stage('Parallel Work') {
            parallel {
                stage('Stage 1 - Time') {
                    steps {
                        sh 'date'
                    }
                }
                stage('Stage 2 - Uptime') {
                    steps {
                        sh 'uptime'
                    }
                }
            }
        }
    }
}