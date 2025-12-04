
# AWS CI/CD Demo – Terraform Infrastructure


##  Full AWS Infrastructure Architecture

```
                               ┌──────────────────────────────┐
                               │            Internet           │
                               └───────────────┬──────────────┘
                                               │
                                        Public Subnet
                                      (EC2 / Bastion Host)
                                               │
                                   ┌───────────▼───────────┐
                                   │      EC2 Instance      │
                                   │ Backend Server + SSH   │
                                   └───────────┬───────────┘
                                               │
                                        SSH Tunnel (5432)
                                               │
                                      Private Subnet (DB)
                                               │
                                   ┌───────────▼───────────┐
                                   │     RDS PostgreSQL     │
                                   │     Private Database    │
                                   └────────────────────────┘


           ┌──────────────────────────┐              ┌──────────────────────────┐
           │    S3 Static Hosting     │              │           ECR             │
           │  Angular Web Frontend    │              │  Container Repository     │
           └──────────────────────────┘              └──────────────────────────┘

```
``

This Terraform project builds a **production-style AWS environment** including:

###  VPC (Virtual Private Cloud)
- 1 VPC (CIDR: 10.0.0.0/16)
- 1 Public Subnet (10.0.1.0/24)
- 1 Private Subnet (10.0.2.0/24)
- Internet Gateway (IGW)
- Route Tables:
  - Public RT → IGW
  - Private RT → no internet (secure)
- Automatic subnet associations

###  Compute Layer (EC2)
- EC2 instance (t3.micro)
- Acts as Backend Server + Bastion Host
- Installed:
  - Docker
  - AWS CLI
- Auto-generated SSH keypair (Terraform)
- Security Group:
  - Allows SSH only from your IP
  - Allows outbound to RDS

###  Database Layer (Amazon RDS PostgreSQL)
- Engine: PostgreSQL 15.4
- Instance class: db.t3.micro
- Allocated storage: 20GB (gp3)
- Runs in **private subnet**
- Not publicly accessible
- Security Group:
  - Allows only EC2 to connect to port 5432

###  Storage (S3)
- S3 bucket for hosting Angular frontend
- Static website hosting enabled
- Public GET access only

###  Container Registry (ECR)
- Private ECR repository for backend images
- EC2 IAM role allows:
  - `ecr:GetAuthorizationToken`
  - `ecr:BatchCheckLayerAvailability`
  - `ecr:GetDownloadUrlForLayer`
  - `ecr:BatchGetImage`

###  IAM (Identity & Access Management)
- IAM Role for EC2:
  - ECR Pull Access
  - CloudWatch Logs access
  - SSM Parameter Store access
- Instance profile attached automatically

---

#  Repository Structure

```
aws-ci-cd-demo-project-infra/
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── rds/
│   ├── iam/
│   ├── ecr/
│   ├── s3_frontend/
│   └── security_groups/
│
└── environments/
    └── dev/
        ├── main.tf
        ├── variables.tf
        ├── terraform.tfvars (gitignored)
        ├── provider.tf
        └── outputs.tf
```

---

#  Deploy Infrastructure

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

---

#  SSH Access

Terraform generates:

```
environments/dev/generated-ec2-key.pem
```

SSH command:

```
ssh -i generated-ec2-key.pem ec2-user@<EC2_PUBLIC_IP>
```

---

#  Connect to RDS (via EC2 Tunnel)

```
ssh -i generated-ec2-key.pem -L 5432:<rds-endpoint>:5432 ec2-user@<EC2_PUBLIC_IP>
```

---

#  Destroy Infrastructure to Save Cost

```
terraform destroy -auto-approve
```
---

#  Security Best Practices Followed

- No secrets stored in repo
- Private RDS subnet
- Strict Security Groups
- No NAT Gateway 
- IAM least privilege
- Auto-generated keypair

---

