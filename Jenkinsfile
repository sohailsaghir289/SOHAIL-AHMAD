// Optional: the same job as a Jenkins Pipeline (the documentation uses a Freestyle project).
pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('SonarQube Analysis') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'
                    withSonarQubeEnv('Sonar-Server') {
                        sh "${scannerHome}/bin/sonar-scanner"
                    }
                }
            }
        }
        stage('Deploy to Docker Server') {
            steps {
                sshPublisher(publishers: [sshPublisherDesc(
                    configName: 'docker-server',
                    transfers: [sshTransfer(
                        sourceFiles: '**/*',
                        execCommand: '''cd /home/ubuntu
docker stop my-site || true
docker rm my-site || true
docker build -t my-website-image .
docker run -d -p 80:80 --name my-site my-website-image'''
                    )]
                )])
            }
        }
    }
}
