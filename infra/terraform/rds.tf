module "database" {
  source = "./modules/rds"

  name_prefix = local.name_prefix
  common_tags = local.common_tags

  vpc_id        = module.network.vpc_id
  db_subnet_ids = module.network.private_db_subnet_ids

  eks_security_group_id = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id

  db_engine_version = var.db_engine_version
  db_instance_class = var.db_instance_class
  db_name           = var.db_name
  db_username       = var.db_username
}
