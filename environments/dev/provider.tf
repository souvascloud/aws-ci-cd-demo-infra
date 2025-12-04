##############################################
# AWS Provider Configuration for DEV Environment
##############################################

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
    }
    http = {
      source  = "hashicorp/http"
    }
    local = {
      source  = "hashicorp/local"
    }
  }

  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.aws_region
}
