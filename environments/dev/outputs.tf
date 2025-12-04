##############################################
# DEV ENV OUTPUTS
##############################################

output "ec2_public_ip" {
  value = module.ec2.public_ip
}

output "ec2_public_dns" {
  value = module.ec2.public_dns
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}

output "backend_ecr_repo" {
  value = module.ecr.backend_repo_url
}

output "frontend_bucket_name" {
  value = module.s3_frontend.bucket_name
}

output "frontend_website_url" {
  value = module.s3_frontend.website_url
}
