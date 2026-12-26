terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-211177972090-sa-east-1"
    region       = "sa-east-1"
    key          = "sa/client1/metrics-server/terraform.tfstate"
    use_lockfile = true
  }
}
