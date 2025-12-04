##############################################
# EC2 MODULE - MAIN FILE
# Backend + Bastion EC2 Instance
##############################################

resource "aws_instance" "backend" {
  ami                         = "ami-0cca134ec43cf708f"  # Amazon Linux 2 (ap-south-1)
  instance_type               = "t3.micro"
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.ec2_security_group_id]

  key_name                    = var.ec2_key_name
  iam_instance_profile        = var.iam_instance_profile
  associate_public_ip_address = true

  # -------------------------------------------------
  # Inject Shell Script (user_data)
  # -------------------------------------------------
  user_data = file("${path.module}/user_data.sh")

  # IMPORTANT: Recreate EC2 when user_data changes
  user_data_replace_on_change = true

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "optional"
  }

  tags = {
    Name = "${var.project_name}-backend-ec2"
  }
}
