##############################################
# VARIABLES for Security Groups Module
##############################################

variable "vpc_id" {
  type        = string
  description = "ID of the VPC"
}

variable "allowed_ssh_cidr" {
  type        = string
  description = "Your IP address for secure SSH access (x.x.x.x/32)"
}

# Optional: Open backend port 8080 or 80
variable "backend_port" {
  type        = number
  description = "Port on which backend API runs (default 8080)"
  default     = 8080
}
