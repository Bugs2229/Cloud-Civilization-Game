resource "aws_vpc" "colony" {
  cidr_block           = "10.57.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = { Name = var.name }
}

resource "aws_internet_gateway" "colony" {
  vpc_id = aws_vpc.colony.id
}

resource "aws_subnet" "public" {
  count                   = 2
  vpc_id                  = aws_vpc.colony.id
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  cidr_block              = cidrsubnet(aws_vpc.colony.cidr_block, 8, count.index + 1)
  map_public_ip_on_launch = true
  tags                    = { Name = format("%s-public-%s", var.name, count.index + 1) }
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.colony.id
}

resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.colony.id
}

resource "aws_route_table_association" "public" {
  count          = 2
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_subnet" "private" {
  count             = 2
  vpc_id            = aws_vpc.colony.id
  availability_zone = data.aws_availability_zones.available.names[count.index]
  cidr_block        = cidrsubnet(aws_vpc.colony.cidr_block, 8, count.index + 101)
  tags              = { Name = format("%s-private-%s", var.name, count.index + 1) }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.colony.id
}

resource "aws_route_table_association" "private" {
  count          = 2
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}
