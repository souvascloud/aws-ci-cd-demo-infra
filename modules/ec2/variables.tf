##############################################
# VARIABLES for EC2 Module
##############################################

variable "project_name" {
  type        = string
  description = "Project name for tagging EC2 resources"
}

variable "public_subnet_id" {
  type        = string
  description = "Public subnet ID where EC2 will be launched"
}

variable "ec2_security_group_id" {
  type        = string
  description = "Security Group ID for EC2 instance"
}

variable "ec2_key_name" {
  type        = string
  description = "EC2 key pair name for SSH access"
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile for EC2"
}

# Optional DB values to inject via user_data or env variables
variable "db_username" {
  type        = string
  description = "Postgres DB username"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Postgres DB password"
}

variable "db_name" {
  type        = string
  description = "Postgres DB name"
}
