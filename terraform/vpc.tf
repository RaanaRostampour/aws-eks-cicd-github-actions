# Create a VPC for the EKS cluster.
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  # Project VPC name.
  name = "${var.project_name}-vpc"

  # Main CIDR block for the VPC.
  cidr = "10.0.0.0/16"

  # Use two availability zones for high availability.
  azs = ["eu-west-1a", "eu-west-1b"]

  # Public subnets for EKS worker nodes and LoadBalancer.
  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  # Automatically assign public IPs to instances launched in public subnets.
  map_public_ip_on_launch = true

  # Required for EKS networking and service discovery.
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Disable NAT Gateway to reduce cost for this demo project.
  enable_nat_gateway = false

  # Tags required by Kubernetes to create AWS LoadBalancers in public subnets.
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  tags = {
    Project = var.project_name
  }
}
