# Create a VPC
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags       = var.tags
}
#Subnet within the VPC
resource "aws_subnet" "this" {
  for_each = var.subnets

  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value.cidr_block
  availability_zone = try(each.value.availability_zone, null)

  tags = merge(var.subnet_tags, try(each.value.tags, {}))
}

#Internet Gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = var.tags
}
#Route Table with routes
resource "aws_route_table" "main" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = var.route
    gateway_id = aws_internet_gateway.main.id
  }

  tags = var.tags
}
resource "aws_route_table_association" "a" {
  for_each       = aws_subnet.this
  subnet_id      = each.value.id
  route_table_id = aws_route_table.main.id
}