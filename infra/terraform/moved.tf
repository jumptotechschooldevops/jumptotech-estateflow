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



