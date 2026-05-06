
# aws-eks-cicd-github-actions

Secure CI/CD pipeline on AWS EKS using GitHub Actions, Docker, Terraform, and OIDC (no static AWS access keys)

---

## Overview

This project demonstrates a secure, production-style CI/CD pipeline for deploying a containerized application to AWS EKS.

Authentication to AWS is handled using GitHub OIDC, eliminating the need for long-lived AWS access keys.

The focus of this project is on infrastructure, deployment automation, and security best practices.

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
Kubernetes Ingress → AWS Application Load Balancer
```

---

## Tech Stack

* AWS EKS
* Amazon ECR
* AWS IAM
* AWS STS
* GitHub OIDC
* Terraform
* Docker
* Kubernetes
* GitHub Actions

---

## Application

This project uses a minimal NGINX-based sample application (hello-world style).

The goal is not application complexity, but demonstrating a secure CI/CD pipeline and Kubernetes-based deployment.

---

## CI/CD Flow

1. Developer pushes code to GitHub
2. GitHub Actions requests an OIDC token
3. AWS STS validates the token and returns temporary credentials
4. Docker image is built
5. The image is pushed to Amazon ECR
6. Kubernetes manifests are applied to AWS EKS
7. Deployment is updated and rolled out

---

## CI/CD Workflow (GitHub Actions)

The pipeline is defined in `.github/workflows/deploy.yml` and performs:

1. Authenticate to AWS using OIDC
2. Build Docker image
3. Push image to Amazon ECR
4. Update Kubernetes deployment
5. Trigger rolling update on EKS

Full workflow available at:
.github/workflows/deploy.yml

## Security Approach

* This project avoids the use of long-lived AWS credentials and follows modern cloud security practices
* No static secrets stored in repository or CI environment
* Only non-sensitive identifiers (e.g., IAM Role ARN) are used

### Key Points

* No AWS access keys stored in GitHub
* Authentication handled via GitHub OIDC
* Temporary credentials issued by AWS STS
* IAM role assumption restricted to specific repository and branch
* Least privilege access applied to ECR and EKS resources
* EKS access controlled via IAM and Kubernetes RBAC (access entries)

### Why This Matters

Using OIDC reduces the risk of credential leakage and aligns with zero-trust principles.

All access is temporary and scoped to only what is required.

---

## Project Structure

```text
.
├── app/                  # Application source code and Dockerfile
├── k8s/                  # Kubernetes manifests
├── terraform/            # AWS infrastructure and IAM configuration
├── .github/workflows/    # GitHub Actions workflow
├── docs/                 # Notes, cleanup steps, troubleshooting
└── README.md
```

---

## Getting Started

### Prerequisites

* AWS account
* Terraform installed
* Docker installed
* kubectl configured
* GitHub repository

---

### Setup

1. Clone the repository

```bash
git clone https://github.com/your-username/aws-eks-cicd-github-actions.git
cd aws-eks-cicd-github-actions
```

2. Configure Terraform variables as needed (region, naming, etc.)

3. Deploy infrastructure

```bash
cd terraform
terraform init
terraform apply
```

4. Configure GitHub OIDC with AWS

* Create an IAM role with OIDC trust
* Restrict it to your repository and branch
* Attach required permissions (ECR, EKS)

5. Push code to trigger the pipeline

```bash
git push origin main
```

---

## Cleanup

To avoid unnecessary AWS costs:

```bash
kubectl delete ingress --all
kubectl delete svc --all
kubectl delete deployment --all
terraform destroy
```

Note: AWS Load Balancers, ENIs, and NAT Gateways may take a few minutes to be fully removed due to dependency cleanup.

---

## Key Takeaway

```text
Authentication does not equal authorization
```

GitHub OIDC handles authentication, while IAM roles and EKS access control define authorization.

---

## Resume Highlight

Production-style cloud engineering project demonstrating:

- Secure CI/CD using GitHub OIDC (no static credentials)
- Infrastructure as Code with Terraform
- Kubernetes-based application deployment on AWS EKS
- Container build and delivery pipeline via Amazon ECR
- Cost-awareness and cleanup practices in cloud environments
