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
                    sh "go build -o main ."
                }
            }
        }
        stage('Deploy') {
            steps {
                withCredentials([sshUserPrivateKey(
                    credentialsId: 'target-ssh',
                    keyFileVariable: 'SSH_KEY',
                    usernameVariable: 'SSH_USER'
                )]) {
                    sh 'ansible-playbook -i hosts.ini --private-key=$SSH_KEY --user=$SSH_USER playbook.yml'
                }
            }
        }
    }
}
