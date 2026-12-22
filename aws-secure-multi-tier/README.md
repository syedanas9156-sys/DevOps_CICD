# Secure Multi-Tier Application Network on AWS

Terraform provisions a VPC, public and private subnets, an internet gateway, public routing and a web security group that allows HTTP/HTTPS only. The private subnet has no direct internet route. This is the network foundation for a multi-tier application.

## Requirements
- Terraform >= 1.5
- AWS CLI credentials with VPC networking permissions

## Deploy
```bash
cd terraform
terraform init
terraform plan
terraform apply
```

Review the plan and AWS charges before applying. Set `aws_region`, `availability_zone` and allowed CIDR variables as appropriate. Do not expose administrative ports publicly. Run `terraform destroy` to remove resources.

The configuration creates network infrastructure, not EC2/database application tiers. A live deployment must be applied and validated in an AWS account before claiming it as deployed.
