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
        withCredentials([string(credentialsId: 'k8s-token', variable: 'K8S_TOKEN')]) {
          withKubeConfig([credentialsId: 'k8s-token', serverUrl: 'https://kubernetes:6443']) {
            sh 'kubectl apply -f pod.yaml'
    }
}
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
