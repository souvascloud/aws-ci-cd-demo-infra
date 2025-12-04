##############################################
# RDS MODULE 
# PostgreSQL inside PRIVATE subnet only
##############################################

##############
# DB SUBNET GROUP 
##############
resource "aws_db_subnet_group" "this" {
  name        = "${var.project_name}-db-subnet-group"
  description = "Subnet group for RDS"

  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.project_name}-db-subnet-group"
  }
}

##############
# PARAMETER GROUP (Optional but recommended)
##############
resource "aws_db_parameter_group" "postgres_params" {
  name        = "${var.project_name}-postgres-params"
  family      = "postgres15"



  tags = {
    Name = "${var.project_name}-postgres-params"
  }
}

##############
# RDS POSTGRESQL INSTANCE
##############
resource "aws_db_instance" "postgres" {
  identifier                   = "${var.project_name}-postgres-db"
  engine                        = "postgres"
  engine_version                = var.engine_version
  instance_class                = var.instance_class
  port                          = var.db_port

  allocated_storage             = var.allocated_storage
  max_allocated_storage         = var.max_allocated_storage
  storage_type                  = var.storage_type

  username                      = var.db_username
  password                      = var.db_password

  db_subnet_group_name          = aws_db_subnet_group.this.name
  parameter_group_name          = aws_db_parameter_group.postgres_params.name

  vpc_security_group_ids = [
    var.rds_security_group_id
  ]

  publicly_accessible = false
  multi_az            = false       
  skip_final_snapshot = true       

  deletion_protection = false        # Enable for prod

  tags = {
    Name = "${var.project_name}-postgres-db"
  }
}
