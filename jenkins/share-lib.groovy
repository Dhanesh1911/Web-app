@Library('my-lib') _

pipeline {
    agent any
    stages {
        stage('Hello') {
            steps {
                helloWorld('Dhanesh')
            }
        }
    }
}