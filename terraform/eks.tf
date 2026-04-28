# Create an EKS cluster using the VPC created in vpc.tf.
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  # EKS cluster name and Kubernetes version.
  cluster_name    = "${var.project_name}-eks"
  cluster_version = "1.31"

  # Public API access is enabled for this demo project.
  cluster_endpoint_public_access = true

  # Use the custom VPC and public subnets.
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnets

  # Enable the new EKS access entry API.
  enable_cluster_creator_admin_permissions = true

  # Managed node group for running application pods.
  eks_managed_node_groups = {
    default = {
      # Keep the node group small to reduce cost.
      min_size     = 1
      max_size     = 1
      desired_size = 1

      # Small instance type for demo usage.
      instance_types = ["t3.small"]

      # Use on-demand instances for simplicity.
      capacity_type = "ON_DEMAND"
    }
  }

  tags = {
    Project = var.project_name
  }
}
