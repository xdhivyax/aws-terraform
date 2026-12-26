# The VPC is created in ../vpc
data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "terraform-state-211177972090-sa-east-1"
    region = "sa-east-1"
    key    = "sa/client1/vpc/terraform.tfstate"
  }
}
