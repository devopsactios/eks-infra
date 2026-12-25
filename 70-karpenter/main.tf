
# Get existing EKS cluster details
data "aws_eks_cluster" "existing" {
  name = var.cluster_name
}

# Create Karpenter using our custom module
module "karpenter" {
  source = "git::https://github.com/devopsactios/terraform-karpenter-module.git?ref=main"

  project     = var.project
  environment = var.environment
  region      = var.region

  cluster_name = data.aws_eks_cluster.existing.name

  cluster_endpoint = data.aws_eks_cluster.existing.endpoint

  cluster_certificate_authority_data = data.aws_eks_cluster.existing.certificate_authority[0].data

  cluster_version = data.aws_eks_cluster.existing.version

  node_role_name = "${var.project}-${var.environment}-karpenter-node"

  discovery_tag_value = "${var.project}-${var.environment}"
}
