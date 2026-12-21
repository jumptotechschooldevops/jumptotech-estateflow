locals {
  name_prefix = "jumptotech-${var.environment}"


  common_tags = {
    Project     = "Jumptotech"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
