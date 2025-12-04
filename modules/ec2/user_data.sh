#!/bin/bash
# ----------------------------------------------------------
# EC2 User Data Script (Amazon Linux 2)
# Prepares the instance for Docker + AWS CLI + Bastion usage
# ----------------------------------------------------------

exec > /var/log/user-data.log 2>&1
set -x

echo "===== Updating system packages ====="
yum update -y

# ----------------------------------------------------------
# Install AWS CLI v2
# ----------------------------------------------------------
echo "===== Installing AWS CLI v2 ====="
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
yum install -y unzip
unzip awscliv2.zip
sudo ./aws/install
aws --version

# ----------------------------------------------------------
# Install Docker
# ----------------------------------------------------------
echo "===== Installing Docker ====="
amazon-linux-extras install docker -y
systemctl enable docker
systemctl start docker

# Add ec2-user to Docker group
usermod -aG docker ec2-user
echo "Docker installed & service started"

# ----------------------------------------------------------
# Install SSM Agent 
# ----------------------------------------------------------
echo "===== Installing SSM Agent ====="
yum install -y amazon-ssm-agent
systemctl enable amazon-ssm-agent
systemctl start amazon-ssm-agent



