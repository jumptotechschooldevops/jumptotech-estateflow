variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"

}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string

}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "availability_zone" {
  description = "Available zone"
  type        = string
}


variable "environment" {
  type    = string
  default = "dev"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}
variable "subnets" {
  description = "Estateflow subnet configuration"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    type              = string

  }))

}

variable "eks_version" {
  description = "Kubernetes version for EKS"
  type        = string
}

variable "eks_public_access_cidrs" {
  description = "Allowed CIDR blocks for Kubernetes API access"
  type        = list(string)
}

variable "eks_node_instance_types" {
  description = "EC2 instance types for EKS worker nodes"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "eks_node_desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "eks_node_min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 2
}

variable "eks_node_max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 4
}

variable "eks_node_disk_size" {
  description = "Worker node disk size in GB"
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "PostgreSQL engine version"
  type        = string
}

variable "db_instance_class" {
  description = "RDS database instance type"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "EstateFlow database name"
  type        = string
  default     = "estateflow"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  default     = "estateadmin"
}


