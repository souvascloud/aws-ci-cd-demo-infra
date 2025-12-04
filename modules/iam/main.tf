##############################################
# IAM MODULE - MAIN FILE
# Provides IAM Role & Policies for EC2 instance:
#
#  Pull Docker images from ECR
#  Read DB credentials from SSM Parameter Store
##############################################

##############
# IAM ROLE for EC2
##############
resource "aws_iam_role" "ec2_role" {
  name = "${var.project_name}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = {
        Service = "ec2.amazonaws.com"
      },
      Action = "sts:AssumeRole"
    }]
  })
}

##############
# IAM POLICY for EC2 Permissions
##############
resource "aws_iam_policy" "ec2_policy" {
  name        = "${var.project_name}-ec2-policy"
  description = "EC2 permissions for ECR, SSM, CloudWatch Logs"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      # 1. Allow EC2 to pull images from ECR
      {
        Effect = "Allow",
        Action = [
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage"
        ],
        Resource = "*"
      },

      # 2. Allow EC2 to read DB credentials from SSM Parameter Store
      {
        Effect   = "Allow",
        Action   = [
          "ssm:GetParameter",
          "ssm:GetParameters",
          "ssm:GetParameterHistory"
        ],
        Resource = "arn:aws:ssm:*:*:parameter/*"
      },

      # 3. (Optional) Allow EC2 to write logs to CloudWatch
      {
        Effect = "Allow",
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      }
    ]
  })
}

##############
# ATTACH POLICY TO ROLE
##############
resource "aws_iam_role_policy_attachment" "ec2_role_attach" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.ec2_policy.arn
}

##############
# IAM INSTANCE PROFILE (required for EC2)
##############
resource "aws_iam_instance_profile" "ec2_instance_profile" {
  name = "${var.project_name}-ec2-instance-profile"
  role = aws_iam_role.ec2_role.name
}
