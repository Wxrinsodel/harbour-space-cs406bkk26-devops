pipeline {
  agent any

  environment {
    // Use an ephemeral ttl.sh image tag as required by the challenge
    IMAGE = "ttl.sh/warinsodel-cs406-app-${BUILD_NUMBER}:2h"
  }

  stages {
    stage('Build Image') {
      steps {
        sh "docker build -t ${IMAGE} ."
      }
    }

    stage('Push Image') {
      steps {
        sh "docker push ${IMAGE}"
      }
    }

    stage('Deploy to Kubernetes') {
      steps {
        // Update pod.yaml to use the newly built ttl.sh image tag, then apply
        sh "sed -i 's|image:.*|image: ${IMAGE}|g' pod.yaml"
        withKubeConfig([credentialsId: 'k8s-token', serverUrl: 'https://kubernetes:6443']) {
          sh 'kubectl apply -f pod.yaml'
        }
      }
    }
  }
}
