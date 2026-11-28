# FINACLE - Enterprise Banking DevOps Simulation

## Project Overview
A Finacle-inspired banking application infrastructure
and DevOps automation project.

## Architecture
GitHub -> Jenkins -> Terraform -> AWS

## Technology Stack
- AWS
- Terraform
- Jenkins
- Git and GitHub
- Ansible
- Docker
- Kubernetes
- Prometheus and Grafana

## Environments
- DEV
- UAT
- PROD

## Infrastructure Automation
Terraform will provision and manage AWS infrastructure
through an automated Jenkins pipeline.

## CI/CD Workflow
1. Developer commits code to GitHub.
2. Pull request triggers validation.
3. Jenkins checks out the repository.
4. Terraform format and validation run.
5. Security checks execute.
6. Terraform plan is generated.
7. Approved changes are applied.
8. AWS infrastructure is verified.

## Security Principles
- Never commit AWS credentials.
- Never commit Terraform state files.
- Use least-privilege IAM permissions.
- Use remote state and locking.
- Require approval for production changes.

## Project Status
Phase 1: GitHub repository setup.
