module "sg" {
    count = length(var.sg_names)
    source = "git::https://github.com/devopsactios/terraform-aws-sg-module.git?ref=main"
    project = var.project
    environment = var.environment
    sg_name = var.sg_names[count.index]
    vpc_id = local.vpc_id

}