# Networking outputs

output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  value = module.network.vpc_cidr
}

output "internet_gateway_id" {
  value = module.network.internet_gateway_id
}

output "nat_gateway_id" {
  value = module.network.nat_gateway_id
}

output "nat_public_ip" {
  value = module.network.nat_public_ip
}

output "private_app_subnet_ids" {
  value = module.network.private_app_subnet_ids
}

output "public__subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_db_subnet_ids" {
  value = module.network.private_db_subnet_ids
}

# AMI outputs

output "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}

output "ami_name" {
  value = data.aws_ami.amazon_linux.name
}

# EKS outputs

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.main.name
}

output "eks_cluster_endpoint" {
  description = "Kubernetes API endpoint"
  value       = aws_eks_cluster.main.endpoint
}

output "eks_cluster_version" {
  description = "Kubernetes version"
  value       = aws_eks_cluster.main.version
}

output "eks_cluster_security_group_id" {
  description = "EKS cluster security group ID"
  value       = aws_eks_cluster.main.vpc_config[0].cluster_security_group_id
}

output "eks_node_group_name" {
  description = "EKS managed node group name"
  value       = aws_eks_node_group.main.node_group_name
}

output "eks_cluster_role_arn" {
  description = "EKS control plane IAM role ARN"
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_node_role_arn" {
  description = "EKS worker node IAM role ARN"
  value       = aws_iam_role.eks_node.arn
}

# RDS outputs

output "rds_identifier" {
  value = module.database.identifier
}

output "rds_endpoint" {
  value = module.database.endpoint
}

output "rds_address" {
  value = module.database.address
}

output "rds_port" {
  value = module.database.port
}

output "rds_database_name" {
  value = module.database.database_name
}

output "rds_security_group_id" {
  value = module.database.security_group_id
}

output "rds_secret_arn" {
  value = module.database.secret_arn
}
