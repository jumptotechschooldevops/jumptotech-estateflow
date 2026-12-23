resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }
  tags = {
    Name = "${var.environment}-public-route-table"
  }

}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }
  tags = {
    Name = "${var.environment}-private-route-table"
  }

}

resource "aws_route_table_association" "public" {
  for_each = {
    for key, value in var.subnets :
    key => value if value.type == "public"
  }
  subnet_id      = aws_subnet.main[each.key].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  for_each = {
    for key, value in var.subnets :
    key => value if value.type == "app"
  }
  subnet_id      = aws_subnet.main[each.key].id
  route_table_id = aws_route_table.private.id
}
resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.environment}-database-route-table"
  }
}
resource "aws_route_table_association" "database" {
  for_each = {
    for key, value in var.subnets :
    key => value if value.type == "db"

  }
  subnet_id      = aws_subnet.main[each.key].id
  route_table_id = aws_route_table.database.id

}


