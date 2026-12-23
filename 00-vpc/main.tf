module "vpc" {
  source = "git::https://github.com/devopsactios/terraform-aws-vpc.git?ref=main"
  project = var.project
  environment = var.environment
}