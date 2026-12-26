terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-211177972090-eu-west-1"
    region       = "eu-west-1"
    key          = "eu/client1/metrics-server/terraform.tfstate"
    use_lockfile = true
  }
}
