pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {

        stage('Verify Jenkins Agent') {
            steps {
                echo 'FINACLE DevOps Pipeline Started'

                sh '''
                    echo "Build User:"
                    whoami

                    echo "Workspace:"
                    pwd

                    echo "Git Version:"
                    git --version
                '''
            }
        }

        stage('Verify GitHub Repository') {
            steps {
                sh '''
                    echo "Repository Information:"
                    git log -1 --oneline

                    echo "Current Branch:"
                    git branch --show-current
                '''
            }
        }

        stage('Pipeline Success') {
            steps {
                echo 'FINACLE CI Pipeline Completed Successfully!'
            }
        }
    }

    post {
        success {
            echo 'FINACLE Pipeline: SUCCESS'
        }

        failure {
            echo 'FINACLE Pipeline: FAILED'
        }
    }
}
