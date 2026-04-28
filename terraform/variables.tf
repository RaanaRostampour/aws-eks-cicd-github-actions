# Project name (used for naming resources)
variable "project_name" {
  default = "devops-oidc-demo"
}

# GitHub repository owner or organization name.
variable "github_owner" {
  description = "GitHub username or organization that owns the repository"
  type        = string
}

# GitHub repository name.
variable "github_repo" {
  description = "GitHub repository name allowed to assume the AWS IAM role"
  type        = string
}

variable "github_branch" {
  description = "GitHub branch allowed to assume the IAM role"
  type        = string
  default     = "master"
}
