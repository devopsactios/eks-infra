module "eks" {
  source = "git::https://github.com/devopsactios/terraform-aws-eks.git?ref=main"

   project     = var.project
   environment = var.environment
   cluster_version            = var.eks_version
   vpc_id                     = local.vpc_id
   private_subnet_ids         = local.private_subnet_ids
   cluster_security_group_ids = [local.eks_control_plane_sg_id]
   node_security_group_ids    = [local.eks_node_sg_id]
   public_access_cidrs = var.public_access_cidrs
   

    node_instance_types = ["t3.medium"]
    node_capacity_type  = "ON_DEMAND"
    node_desired_size = 2
    node_min_size     = 2
    node_max_size     = 4



}
