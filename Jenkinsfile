pipeline {
    agent any

    environment {
        EC2_HOST = '16.171.151.139'
        EC2_USER = 'ubuntu'
        SSH_CRED = 'hw5-key'
        APP_NAME = 'main'
        SERVICE_NAME = 'main.service'
    }

    stages {
        stage('Deploy to EC2') {
            steps {
                withCredentials([sshUserPrivateKey(credentialsId: "${SSH_CRED}", keyFileVariable: 'SSH_KEY', usernameVariable: 'SSH_USER')]) {
                    sh """
                        chmod 600 ${SSH_KEY}
                        scp -o StrictHostKeyChecking=no -i ${SSH_KEY} ${APP_NAME} ${SERVICE_NAME} ${EC2_USER}@${EC2_HOST}:/home/${EC2_USER}/
                        ssh -o StrictHostKeyChecking=no -i ${SSH_KEY} ${EC2_USER}@${EC2_HOST} '
                            chmod +x /home/${EC2_USER}/${APP_NAME}
                            sudo mv /home/${EC2_USER}/${SERVICE_NAME} /etc/systemd/system/${SERVICE_NAME}
                            sudo systemctl daemon-reload
                            sudo systemctl enable ${SERVICE_NAME}
                            sudo systemctl restart ${SERVICE_NAME}
                        '
                    """
                }
            }
        }
    }
}
