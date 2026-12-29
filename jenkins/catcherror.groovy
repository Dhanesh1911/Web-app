pipeline {
    agent any

    stages {
        stage('Stage 1') {
            steps {
                catchError(buildResult: 'FAILURE', stageResult: 'FAILURE') {
                    sh 'exit 1'
                }
            }
        }
        stage('Stage 2') {
            steps {
                echo 'Stage 2 still runs'
            }
        }
    }
}