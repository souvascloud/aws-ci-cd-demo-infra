##############################################
# SECURITY GROUPS MODULE - MAIN FILE
# Creates:
#  - EC2 Security Group (SSH + backend port)
#  - RDS Security Group (allow only EC2)
##############################################


##############
# EC2 SECURITY GROUP
##############
resource "aws_security_group" "ec2_sg" {
  name        = "ec2-sg"
  description = "Security group for EC2 instance"
  vpc_id      = var.vpc_id

  ###################
  # Inbound Rules
  ###################

  # SSH - ONLY from your IP
  ingress {
    description = "SSH access from developer machine"   
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]               
  }

  # Backend API port - open for testing
  ingress {
    description = "Backend application port"
    from_port   = var.backend_port
    to_port     = var.backend_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ###################
  # Outbound Rules
  ###################
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-sg"
  }
}

##############
# RDS SECURITY GROUP
##############
resource "aws_security_group" "rds_sg" {
  name        = "rds-sg"
  description = "Security group for RDS instance"
  vpc_id      = var.vpc_id

  ingress {
    description = "Allow PostgreSQL from EC2 SG"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    security_groups = [
      aws_security_group.ec2_sg.id
    ]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "rds-sg"
  }
}
