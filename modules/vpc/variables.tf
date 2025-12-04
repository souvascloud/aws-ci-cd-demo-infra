##############################################
# VARIABLES for VPC Module
##############################################

variable "project_name" {
  type        = string
  description = "Name prefix for tagging resources"
}

variable "aws_region" {
  type        = string
  description = "AWS region where VPC will be created"
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

##########################################################
# PUBLIC SUBNET CIDRs (TWO AZs)
##########################################################

variable "public_subnet_cidr_1" {
  type        = string
  description = "CIDR block for public subnet in AZ1"
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr_2" {
  type        = string
  description = "CIDR block for public subnet in AZ2"
  default     = "10.0.4.0/24"
}

##########################################################
# PRIVATE SUBNET CIDRs (TWO AZs) — REQUIRED FOR RDS
##########################################################

variable "private_subnet_cidr_1" {
  type        = string
  description = "CIDR block for private subnet in AZ1"
  default     = "10.0.2.0/24"
}

variable "private_subnet_cidr_2" {
  type        = string
  description = "CIDR block for private subnet in AZ2"
  default     = "10.0.3.0/24"
}

##########################################################
# AVAILABILITY ZONES
##########################################################

variable "az1" {
  type        = string
  description = "Primary Availability Zone"
  default     = "ap-south-1a"
}

variable "az2" {
  type        = string
  description = "Secondary Availability Zone"
  default     = "ap-south-1b"
}
