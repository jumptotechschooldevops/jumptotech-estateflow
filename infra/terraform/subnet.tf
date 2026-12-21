resource "aws_subnet" "main" {
  for_each = var.subnets



  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = each.value.type == "public"


  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-${each.key}"
    Type = each.value.type
  })

}






