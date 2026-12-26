terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-state-211177972090-ca-central-1"
    region       = "ca-central-1"
    key          = "ca/client1/metrics-server/terraform.tfstate"
    use_lockfile = true
  }
}
