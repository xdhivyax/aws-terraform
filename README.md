# Terraform repo

Each folder under `<region>/client1/` is a separate Terraform project with its own state.
Apply them in this order:

1. `vpc/` and `s3/` (private, versioned bucket; `s3/` depends on nothing)
2. `eks/` (cluster and t3.medium managed node group)
3. `aws-load-balancer-controller/` (ingress, use `ingressClassName: alb`)
4. `ebs-csi/` (default gp3 StorageClass), `cluster-autoscaler/`, `metrics-server/`

Destroy in the reverse order. The cluster API endpoint is public and requires IAM authentication.

Regions: sa (sa-east-1), ca (ca-central-1), eu (eu-west-1). AWS account: 211177972090.

A pull request runs plan (folders whose dependency is not deployed yet are only validated). A merge to main runs apply for sa and eu.
For ca, a merge to main runs plan only, one job per folder; apply it with a local run.

## Setup

1. Create a versioned S3 state bucket in each region:
   `terraform-state-211177972090-sa-east-1`, `terraform-state-211177972090-ca-central-1`,
   `terraform-state-211177972090-eu-west-1`.
2. Add the GitHub OIDC provider (`token.actions.githubusercontent.com`) to the account.
3. Create the IAM role `github-actions-terraform` that trusts it. Allow the subjects
   `repo:<org>/<repo>:pull_request` and `repo:<org>/<repo>:environment:<sa|ca|eu>-production`.
4. Create environments `sa-production`, `ca-production`, `eu-production` with required reviewers.

## Local run

    cd sa/client1/vpc
    terraform init
    terraform plan

Local runs need the AWS CLI. The identity must have access to the cluster to manage Helm releases.
