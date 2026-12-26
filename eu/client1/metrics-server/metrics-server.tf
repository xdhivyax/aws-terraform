# Metrics Server: needed for kubectl top and Horizontal Pod Autoscaler
resource "aws_eks_addon" "metrics_server" {
  cluster_name = data.aws_eks_cluster.this.name
  addon_name   = "metrics-server"
}
