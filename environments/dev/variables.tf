##############################################
# Variables for DEV Environment
##############################################

# AWS region where all resources will be created
variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources"
}

# Project name prefix for tagging
variable "project_name" {
  type        = string
  description = "Project name prefix for tagging"
}

# Database configurations
variable "db_username" {
  type        = string
  description = "PostgreSQL database username"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "PostgreSQL database password"
}

variable "db_name" {
  type        = string
  description = "PostgreSQL database name"
}

##############################################
# RDS Optional Variables
##############################################

variable "allocated_storage" {
  type        = number
  description = "Allocated storage for RDS instance"
}

variable "instance_class" {
  type        = string
  description = "RDS instance class (db.t3.micro recommended)"
}

variable "engine_version" {
  type        = string
  description = "PostgreSQL engine version"
}

variable "max_allocated_storage" {
  type        = number
  description = "Max auto scaling storage for RDS"
}
