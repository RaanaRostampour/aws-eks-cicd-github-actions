# aws-eks-cicd-github-actions
Secure CI/CD pipeline on AWS EKS using GitHub Actions, Docker, Terraform and OIDC (no access keys)

# Secure CI/CD Pipeline for AWS EKS using GitHub Actions OIDC

## Overview

This project implements a secure, production-style CI/CD pipeline to deploy a containerized application to AWS EKS.

It uses GitHub Actions OIDC to authenticate with AWS, eliminating the need for long-lived AWS access keys.

---

## Architecture

```text
GitHub Push
   ↓
GitHub Actions
   ↓
OIDC Token → AWS STS → IAM Role
   ↓
Docker Build
   ↓
Amazon ECR
   ↓
AWS EKS
   ↓
Kubernetes LoadBalancer
```

---

## Tech Stack

- AWS EKS
- Amazon ECR
- AWS IAM
- AWS STS
- GitHub OIDC
- Terraform
- Docker
- Kubernetes
- GitHub Actions

---

## Security Highlights

- No AWS access keys stored in GitHub
- Authentication through GitHub OIDC
- Short-lived AWS credentials via AWS STS
- IAM role assumption restricted by GitHub repository and branch
- ECR permissions restricted to the application repository
- EKS access managed using EKS Access Entries

---

## Project Structure

```text
.
├── app/                  # Application source code and Dockerfile
├── k8s/                  # Kubernetes manifests
├── terraform/            # AWS infrastructure and IAM configuration
├── .github/workflows/    # GitHub Actions workflow
├── docs/                 # Notes, cleanup steps, and troubleshooting
└── README.md
```

---

## CI/CD Flow

1. Developer pushes code to GitHub
2. GitHub Actions requests an OIDC token
3. AWS STS validates the token and returns temporary credentials
4. GitHub Actions builds the Docker image
5. The image is pushed to Amazon ECR
6. Kubernetes manifests are applied to AWS EKS
7. The deployment image is updated and rolled out

---

## Goal

Achieve a secure automated deployment pipeline:

```text
git push → OIDC authentication → build → push to ECR → deploy to EKS
```

---

## Key Takeaway

This project demonstrates a real-world DevOps security principle:

```text
Authentication does not equal authorization.
```

GitHub OIDC handles authentication to AWS, while IAM permissions and EKS access entries control authorization.

---

## Notes

This project is designed as a DevOps portfolio project focused on:

- Secure CI/CD authentication
- Infrastructure as Code
- Kubernetes deployment automation
- AWS-native container deployment
- Real-world troubleshooting and cleanup awareness
