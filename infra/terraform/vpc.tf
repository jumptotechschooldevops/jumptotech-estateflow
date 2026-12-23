module "network" {
  source = "./modules/vpc"

  vpc_cidr    = var.vpc_cidr
  environment = var.environment
  subnets     = var.subnets
  name_prefix = local.name_prefix
  common_tags = local.common_tags
}
