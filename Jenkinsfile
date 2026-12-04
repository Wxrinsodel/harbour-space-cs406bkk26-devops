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
                    sh '''
                        mkdir -p ~/.ssh && ssh-keyscan -H target >> ~/.ssh/known_hosts
                        ssh -i $SSH_KEY $SSH_USER@target "sudo systemctl stop myapp.service || true"
                        scp -i $SSH_KEY app/main $SSH_USER@target:~
                        ssh -i $SSH_KEY $SSH_USER@target "sudo systemctl start myapp.service"
                    '''
                }
            }
        }
    }
}
