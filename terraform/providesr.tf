# Configure AWS provider
provider "aws" {
  region = "eu-west-1"
}

# Terraform required version and providers
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
