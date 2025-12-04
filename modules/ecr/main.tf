##############################################
# ECR MODULE - MAIN FILE
##############################################

##############
# BACKEND ECR REPOSITORY
##############
resource "aws_ecr_repository" "backend_repo" {
  name = "${var.project_name}-backend"

  # Security: prevent accidental image overwrites
  image_tag_mutability = "MUTABLE"

  # Lifecycle rules can be added later
  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "${var.project_name}-backend-ecr"
  }
}


##############
# FRONT END ECR REPOSITORY
##############
resource "aws_ecr_repository" "frontend_repo" {
  name = "${var.project_name}-frontend"

  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "${var.project_name}-frontend-ecr"
  }
}
