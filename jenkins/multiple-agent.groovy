pipeline {
    agent none

    stages {
        stage('Build on Linux') {
            agent { label 'linux-agent' }
            steps {
                sh 'uname -a'
            }
        }
        stage('Test on another') {
            agent { label 'test-agent' }
            steps {
                sh 'uptime'
            }
        }
    }
}