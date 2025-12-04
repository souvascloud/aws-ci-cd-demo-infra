##############################################
# DEV ENVIRONMENT - MAIN ENTRY POINT
##############################################

data "http" "myip" {
  url = "https://checkip.amazonaws.com/"
}

locals {
  my_ip = chomp(data.http.myip.response_body)
}


############## 
# VPC MODULE 
##############
module "vpc" {
  source        = "../../modules/vpc"
  project_name  = var.project_name
  aws_region    = var.aws_region
}

############## 
# SECURITY GROUPS MODULE
##############
module "security_groups" {
  source            = "../../modules/security_groups"
  vpc_id            = module.vpc.vpc_id
  allowed_ssh_cidr  = "${local.my_ip}/32"
  backend_port      = 8080
}

############## 
# IAM MODULE (EC2 ROLE + INSTANCE PROFILE)
##############
module "iam" {
  source        = "../../modules/iam"
  project_name  = var.project_name
}

# -----------------------------------------
# AUTOMATIC EC2 KEY PAIR CREATION
# -----------------------------------------
resource "tls_private_key" "ec2_generated_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "generated_key_pair" {
  key_name   = "${var.project_name}-ec2-key"
  public_key = tls_private_key.ec2_generated_key.public_key_openssh
}

resource "local_file" "private_key" {
  filename = "${path.module}/generated-ec2-key.pem"
  content  = tls_private_key.ec2_generated_key.private_key_pem
  file_permission = "0400"
}

############## 
# EC2 MODULE (Backend + Bastion)
##############
module "ec2" {
  source                = "../../modules/ec2"
  project_name          = var.project_name

  public_subnet_id      =  module.vpc.public_subnet_ids[0]
  ec2_security_group_id = module.security_groups.ec2_sg_id
  ec2_key_name          = aws_key_pair.generated_key_pair.key_name

  iam_instance_profile  = module.iam.ec2_instance_profile

  db_username           = var.db_username
  db_password           = var.db_password
  db_name               = var.db_name
}

############## 
# RDS MODULE
##############
module "rds" {
  source                 = "../../modules/rds"
  project_name           = var.project_name

  private_subnet_ids     = module.vpc.private_subnet_ids   
  rds_security_group_id  = module.security_groups.rds_sg_id

  db_username            = var.db_username
  db_password            = var.db_password
  

  allocated_storage      = 20
  instance_class         = "db.t3.micro"
}

############## 
# ECR MODULE
##############
module "ecr" {
  source       = "../../modules/ecr"
  project_name = var.project_name
}

############## 
# S3 FRONTEND MODULE
##############
module "s3_frontend" {
  source       = "../../modules/s3_frontend"
  project_name = var.project_name
}
