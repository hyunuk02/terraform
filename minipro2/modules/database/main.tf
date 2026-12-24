resource "aws_db_subnet_group" "this" {
  name       = "minipro2-db-subnets"
  subnet_ids = values(var.private_subnet_ids)

  tags = {
    Name = "minipro2-db-subnets"
  }
}

resource "aws_rds_cluster" "this" {
  cluster_identifier     = "minipro2-aurora-mysql"
  engine                 = "aurora-mysql"
  database_name          = "appdb"
  master_username        = "appadmin"
  master_password        = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.database_security_group_id]
  skip_final_snapshot    = true

  tags = {
    Name = "minipro2-aurora-mysql"
  }
}

resource "aws_rds_cluster_instance" "this" {
  count              = 2
  identifier         = "minipro2-aurora-instance-${count.index + 1}"
  cluster_identifier = aws_rds_cluster.this.id
  engine             = aws_rds_cluster.this.engine
  instance_class     = "db.t3.medium"

  tags = {
    Name = "minipro2-aurora-instance-${count.index + 1}"
  }
}
