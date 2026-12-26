# VPC
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "${local.name}-vpc"
  cidr = "10.20.0.0/16"

  azs            = ["ca-central-1a", "ca-central-1b"]
  public_subnets = ["10.20.101.0/24", "10.20.102.0/24"]

  # Nodes run in public subnets and need a public IP to reach AWS APIs
  map_public_ip_on_launch = true

  # Lets the load balancer controller find subnets
  public_subnet_tags = { "kubernetes.io/role/elb" = 1 }
}
