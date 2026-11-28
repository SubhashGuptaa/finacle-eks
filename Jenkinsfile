
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    environment {
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout Verification') {
            steps {
                echo 'FINACLE source code checked out from GitHub'

                sh '''
                    git log -1 --oneline
                    git branch --show-current
                '''
            }
        }

        stage('Terraform Version') {
            steps {
                sh 'terraform version'
            }
        }

        stage('Terraform Format') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform fmt -check -diff'
                }
            }
        }

        stage('Terraform Init') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform init -backend=false -input=false'
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir('terraform/environments/dev') {
                    sh 'terraform plan -input=false -no-color'
                }
            }
        }
    }

    post {
        success {
            echo 'FINACLE Terraform CI: SUCCESS'
        }

        failure {
            echo 'FINACLE Terraform CI: FAILED'
        }

        always {
            echo 'FINACLE pipeline execution completed'
        }
    }
}

