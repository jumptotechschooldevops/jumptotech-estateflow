moved {
  from = aws_subnet.public
  to   = aws_subnet.main["public-a"]

}
moved {
  from = aws_subnet.private
  to   = aws_subnet.main["private-app-a"]

}

moved {
  from = aws_route_table_association.public
  to   = aws_route_table_association.public["public-a"]

}

moved {
  from = aws_route_table_association.private
  to   = aws_route_table_association.private["private-app-a"]

}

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

