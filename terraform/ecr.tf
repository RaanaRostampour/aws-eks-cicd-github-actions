# Create ECR repository for Docker images
resource "aws_ecr_repository" "app" {
  name = "${var.project_name}-app"

  image_scanning_configuration {
    scan_on_push = true
  }

  # Allow deleting repo even if images exist
  force_delete = true
}
