# ECR repository URL used by GitHub Actions to push Docker images.
output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}

# ECR repository name used in the CI/CD workflow.
output "ecr_repository_name" {
  value = aws_ecr_repository.app.name
}

# EKS cluster name used by kubectl and GitHub Actions.
output "eks_cluster_name" {
  value = module.eks.cluster_name
}

# IAM role ARN assumed by GitHub Actions through OIDC.
output "github_actions_role_arn" {
  value = aws_iam_role.github_actions.arn
}
