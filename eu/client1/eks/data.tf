# The VPC is created in ../vpc
data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "terraform-state-211177972090-eu-west-1"
    region = "eu-west-1"
    key    = "eu/client1/vpc/terraform.tfstate"
  }
}
