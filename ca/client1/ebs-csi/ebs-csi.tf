# EBS CSI driver, with a default gp3 StorageClass
module "ebs_csi_pod_identity" {
  source  = "terraform-aws-modules/eks-pod-identity/aws"
  version = "~> 2.12"

  name                      = "${local.name}-ebs-csi"
  attach_aws_ebs_csi_policy = true

  associations = {
    this = {
      cluster_name    = data.aws_eks_cluster.this.name
      namespace       = "kube-system"
      service_account = "ebs-csi-controller-sa"
    }
  }
}

resource "aws_eks_addon" "ebs_csi" {
  cluster_name = data.aws_eks_cluster.this.name
  addon_name   = "aws-ebs-csi-driver"

  configuration_values = jsonencode({
    defaultStorageClass = { enabled = true }
  })

  depends_on = [module.ebs_csi_pod_identity]
}
