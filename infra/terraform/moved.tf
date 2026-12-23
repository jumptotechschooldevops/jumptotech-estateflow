# Previous subnet refactoring

moved {
  from = aws_subnet.public
  to   = aws_subnet.main["public-a"]
}

moved {
  from = aws_subnet.private
  to   = aws_subnet.main["private-app-a"]
}

# Previous route association refactoring

moved {
  from = aws_route_table_association.public
  to   = aws_route_table_association.public["public-a"]
}

moved {
  from = aws_route_table_association.private
  to   = aws_route_table_association.private["private-app-a"]
}

# RDS module migration

moved {
  from = aws_db_instance.main
  to   = module.database.aws_db_instance.main
}

moved {
  from = aws_db_subnet_group.main
  to   = module.database.aws_db_subnet_group.main
}

moved {
  from = aws_security_group.rds
  to   = module.database.aws_security_group.rds
}

moved {
  from = aws_vpc_security_group_ingress_rule.rds_from_eks
  to   = module.database.aws_vpc_security_group_ingress_rule.rds_from_eks
}

# VPC module migration

moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_subnet.main
  to   = module.network.aws_subnet.main
}

moved {
  from = aws_internet_gateway.main
  to   = module.network.aws_internet_gateway.main
}

moved {
  from = aws_eip.nat
  to   = module.network.aws_eip.nat
}

moved {
  from = aws_nat_gateway.main
  to   = module.network.aws_nat_gateway.main
}

# Route table migration

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route_table.private
  to   = module.network.aws_route_table.private
}

moved {
  from = aws_route_table.database
  to   = module.network.aws_route_table.database
}

# Public route table associations

moved {
  from = aws_route_table_association.public["public-a"]
  to   = module.network.aws_route_table_association.public["public-a"]
}

moved {
  from = aws_route_table_association.public["public-b"]
  to   = module.network.aws_route_table_association.public["public-b"]
}

# Private application route table associations

moved {
  from = aws_route_table_association.private["private-app-a"]
  to   = module.network.aws_route_table_association.private["private-app-a"]
}

moved {
  from = aws_route_table_association.private["private-app-b"]
  to   = module.network.aws_route_table_association.private["private-app-b"]
}

# Database route table associations

moved {
  from = aws_route_table_association.database
  to   = module.network.aws_route_table_association.database
}
