# The VPC is created in ../vpc
data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "terraform-state-211177972090-ca-central-1"
    region = "ca-central-1"
    key    = "ca/client1/vpc/terraform.tfstate"
  }
}
