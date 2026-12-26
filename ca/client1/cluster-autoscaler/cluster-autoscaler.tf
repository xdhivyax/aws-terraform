# Cluster Autoscaler: scales the managed node group between min_size and max_size
module "cluster_autoscaler_pod_identity" {
  source  = "terraform-aws-modules/eks-pod-identity/aws"
  version = "~> 2.12"

  name                             = "${local.name}-cluster-autoscaler"
  attach_cluster_autoscaler_policy = true
  cluster_autoscaler_cluster_names = [data.aws_eks_cluster.this.name]

  associations = {
    this = {
      cluster_name    = data.aws_eks_cluster.this.name
      namespace       = "kube-system"
      service_account = "cluster-autoscaler"
    }
  }
}

resource "helm_release" "cluster_autoscaler" {
  name       = "cluster-autoscaler"
  repository = "https://kubernetes.github.io/autoscaler"
  chart      = "cluster-autoscaler"
  version    = "9.61.0"
  namespace  = "kube-system"

  values = [yamlencode({
    autoDiscovery = { clusterName = data.aws_eks_cluster.this.name }
    awsRegion     = "ca-central-1"
    # Keep the minor version the same as the cluster's Kubernetes version
    image = { tag = "v1.36.2" }
    rbac  = { serviceAccount = { name = "cluster-autoscaler" } }
  })]

  depends_on = [module.cluster_autoscaler_pod_identity]
}
