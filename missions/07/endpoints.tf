# One NAT gateway is a teaching cost/resilience tradeoff, not a multi-AZ NAT design.
resource "aws_eip" "nat" {
  domain = "vpc"
}

resource "aws_nat_gateway" "colony" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[0].id
  depends_on    = [aws_route.public_internet, aws_route_table_association.public]
}

resource "aws_route" "private_outbound" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.colony.id
}

resource "aws_security_group" "endpoints" {
  name_prefix = format("%s-endpoints-", var.name)
  vpc_id      = aws_vpc.colony.id
}

resource "aws_vpc_security_group_ingress_rule" "endpoint_https" {
  security_group_id            = aws_security_group.endpoints.id
  referenced_security_group_id = aws_security_group.web.id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
}

resource "aws_vpc_endpoint" "management" {
  for_each            = toset(["ssm", "ssmmessages", "secretsmanager"])
  vpc_id              = aws_vpc.colony.id
  service_name        = format("com.amazonaws.%s.%s", var.region, each.value)
  vpc_endpoint_type   = "Interface"
  subnet_ids          = aws_subnet.private[*].id
  security_group_ids  = [aws_security_group.endpoints.id]
  private_dns_enabled = true
}
