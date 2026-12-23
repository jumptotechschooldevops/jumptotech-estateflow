variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "environment" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "common_tags" {
  type = map(string)
}

variable "subnets" {
  description = "EstateFlow subnet configuration"

  type = map(object({
    cidr_block        = string
    availability_zone = string
    type              = string
  }))
}
