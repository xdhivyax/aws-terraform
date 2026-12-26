# The cluster is created in ../eks
data "aws_eks_cluster" "this" {
  name = "${local.name}-eks"
}
