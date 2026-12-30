pipeline {
    agent any

    environment {
        MY_CRED = credentials('my-user-pass')
    }

    stages {
        stage('Test') {
            steps {
                sh 'echo "User is $MY_CRED_USR"'
            }
        }
    }
}