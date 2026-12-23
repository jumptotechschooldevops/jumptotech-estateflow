output "vpc_id" {
  value = aws_vpc.main.id
}

output "vpc_cidr" {
  value = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  value = [
    for key, subnet in aws_subnet.main :
    subnet.id if var.subnets[key].type == "public"
  ]
}

output "private_app_subnet_ids" {
  value = [
    for key, subnet in aws_subnet.main :
    subnet.id if var.subnets[key].type == "app"
  ]
}

output "private_db_subnet_ids" {
  value = [
    for key, subnet in aws_subnet.main :
    subnet.id if var.subnets[key].type == "db"
  ]
}

output "internet_gateway_id" {
  value = aws_internet_gateway.main.id
}

output "nat_gateway_id" {
  value = aws_nat_gateway.main.id
}

output "nat_public_ip" {
  value = aws_eip.nat.public_ip
}
