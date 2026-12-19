pipeline {
  agent any

  options {
    timestamps()
    disableConcurrentBuilds()
  }

  environment {
    IMAGE_NAME = "devops-chain-app"
    IMAGE_TAG  = "ci-${BUILD_NUMBER}"
  }

  stages {
    stage('Verify Toolchain') {
      steps {
        sh '''
          set -e
          git --version
          terraform version
          ansible --version | head -n 1
          docker --version
          docker compose version
        '''
      }
    }

    stage('Validate IaC & Config') {
      steps {
        sh '''
          set -e
          terraform -chdir=terraform validate
          ansible-playbook -i ansible/inventory.ini ansible/setup.yml --syntax-check
        '''
      }
    }

    stage('Build Docker Image') {
      steps {
        sh '''
          set -e
          docker build -t "${IMAGE_NAME}:${IMAGE_TAG}" -t "${IMAGE_NAME}:latest" ./app
        '''
      }
    }

    stage('Smoke Test Compose') {
      steps {
        sh '''
          set -e
          docker compose config -q
          docker compose up -d --wait || docker compose up -d
          sleep 3
          curl -sf http://localhost:8000/health | grep -q "ok"
        '''
      }
    }
  }

  post {
    always {
      sh 'docker compose down --remove-orphans || true'
    }
    success {
      echo "Pipeline OK pour ${IMAGE_NAME}:${IMAGE_TAG}"
    }
    failure {
      echo "Pipeline en echec, verifier les logs ci-dessus."
    }
  }
}
