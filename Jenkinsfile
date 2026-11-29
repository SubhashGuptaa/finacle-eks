pipeline {
    agent any

    options {
        timestamps()
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'FINACLE repository checkout completed'
            }
        }

        stage('Terraform Version') {
            steps {
                sh '/snap/bin/terraform version'
            }
        }

        stage('Terraform Format Check') {
            steps {
                sh '/snap/bin/terraform fmt -check -recursive'
            }
        }

        stage('Validate DEV') {
            steps {
                dir('terraform/environments/dev') {
                    sh '/snap/bin/terraform init -backend=false -input=false'
                    sh '/snap/bin/terraform validate'
                }
            }
        }

        stage('Validate UAT') {
            steps {
                dir('terraform/environments/uat') {
                    sh '/snap/bin/terraform init -backend=false -input=false'
                    sh '/snap/bin/terraform validate'
                }
            }
        }

        stage('Validate PROD') {
            steps {
                dir('terraform/environments/prod') {
                    sh '/snap/bin/terraform init -backend=false -input=false'
                    sh '/snap/bin/terraform validate'
                }
            }
        }
    }

    post {
        success {
            echo 'FINACLE CI PIPELINE: All Terraform validations passed!'
        }

        failure {
            echo 'FINACLE CI PIPELINE: Failed. Check the stage logs.'
        }
    }
}
