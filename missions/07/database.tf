resource "aws_db_subnet_group" "records" {
  name       = var.name
  subnet_ids = aws_subnet.private[*].id
}

resource "aws_security_group" "database" {
  name_prefix = format("%s-db-", var.name)
  description = "PostgreSQL only from the web tier"
  vpc_id      = aws_vpc.colony.id
}

resource "aws_vpc_security_group_ingress_rule" "database_from_web" {
  security_group_id            = aws_security_group.database.id
  referenced_security_group_id = aws_security_group.web.id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
}

resource "aws_db_instance" "records" {
  identifier                  = var.name
  engine                      = "postgres"
  instance_class              = "db.t3.micro"
  allocated_storage           = 20
  storage_type                = "gp3"
  storage_encrypted           = true
  db_name                     = "asteria"
  username                    = "asteria_admin"
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.records.name
  vpc_security_group_ids      = [aws_security_group.database.id]
  publicly_accessible         = false
  multi_az                    = false
  backup_retention_period     = 1
  deletion_protection         = false
  # DISPOSABLE LAB ONLY: destroy discards the database. Never use real civic data.
  skip_final_snapshot = true
}

# This permits this lab instance to retrieve only this generated DB secret.
# A real application should use a limited DB user, not the bootstrap master user.
resource "aws_iam_role_policy" "database_secret" {
  name = format("%s-read-db-secret", var.name)
  role = aws_iam_role.web.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["secretsmanager:GetSecretValue"]
      Resource = aws_db_instance.records.master_user_secret[0].secret_arn
    }]
  })
}
