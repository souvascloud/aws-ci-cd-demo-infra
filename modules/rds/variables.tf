##############################################
# VARIABLES for RDS PostgreSQL Module
##############################################

variable "project_name" {
  type        = string
  description = "Prefix for naming RDS resources"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnets for RDS subnet group"
}

variable "rds_security_group_id" {
  type        = string
  description = "Security group allowing only EC2 access to RDS"
}

variable "db_username" {
  type        = string
  description = "PostgreSQL master username"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "PostgreSQL master password"
}

variable "db_port" {
  type        = number
  default     = 5432
  description = "Database port"
}

variable "allocated_storage" {
  type        = number
  default     = 20
  description = "Allocated storage in GB"
}

variable "max_allocated_storage" {
  type        = number
  default     = 50
  description = "Auto-scaling storage (optional)"
}

variable "instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "RDS instance type"
}

variable "storage_type" {
  type        = string
  default     = "gp3"
  description = "gp3 recommended for cost efficiency"
}

variable "engine_version" {
  type        = string
  default     = "15"
  description = "PostgreSQL engine version"
}
