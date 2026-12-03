pipeline {
    agent any
    tools {
        go "1.27.3"
    }
    triggers {
        pollSCM('H/5 * * * *')
    }
    stages {
        stage('Test') {
            steps {
                dir('app') {
                    sh "go test ./..."
                }
            }
        }
        stage('Build') {
            steps {
                dir('app') {
                    sh "go build -o myapp ."
                }
            }
        }
        stage('Deploy') {
            steps {
                sh 'scp main laborant@target:~'
                }
        }

    }
}
