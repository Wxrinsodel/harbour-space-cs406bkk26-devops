pipeline {
  agent any

  environment {
    DOCKER_HUB_REPO = 'docker.io/warinsodel/cs406-app'
  }

  stages {
    stage('Build Image') {
      steps {
        sh "docker build -t ${DOCKER_HUB_REPO}:${BUILD_NUMBER} ."
      }
    }

    stage('Push Image') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'HUB_USER', passwordVariable: 'HUB_TOKEN')]) {
          sh '''
            set +x
            printf '%s' "$HUB_TOKEN" | docker login --username "$HUB_USER" --password-stdin
            docker push "${DOCKER_HUB_REPO}:${BUILD_NUMBER}"
            docker logout
          '''
        }
      }
    }

    stage('Deploy to Docker VM') {
      steps {
        withCredentials([sshUserPrivateKey(credentialsId: 'target-ssh', keyFileVariable: 'SSH_KEY', usernameVariable: 'SSH_USER')]) {
          sh """
            ssh -o BatchMode=yes -o StrictHostKeyChecking=yes -o IdentitiesOnly=yes -i "\$SSH_KEY" "\$SSH_USER@docker" '
              docker pull ${DOCKER_HUB_REPO}:${BUILD_NUMBER} &&
              docker rm -f cs406-app || true &&
              docker run -d --name cs406-app -p 4444:4444 ${DOCKER_HUB_REPO}:${BUILD_NUMBER}
            '
          """
        }
      }
    }
  }
}
