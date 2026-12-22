# Secure Multi-Tier Application Deployment on AWS

**Status: Project blueprint / implementation in progress**

## Objective
Design a secure AWS network layout for a multi-tier application.

## Planned architecture
- VPC with public and private subnets across availability zones.
- Internet Gateway and controlled routing.
- Application tier on EC2 in private subnets.
- Load balancer in public subnets (optional implementation stage).
- Security groups with minimum required inbound access.
- IAM instance role instead of static credentials.
- CloudWatch logs and basic health monitoring.

## Planned implementation
1. Define VPC, subnet, route and security-group resources.
2. Provision infrastructure with Terraform.
3. Deploy a sample application to the private application tier.
4. Restrict administrative access and document access paths.
5. Add monitoring and teardown instructions.

## Security
Do not expose database or application instances directly to the internet. Do not commit credentials or state files containing secrets.

## Validation checklist
- [ ] Network diagram
- [ ] Terraform configuration
- [ ] Least-privilege security groups and IAM
- [ ] Application deployment
- [ ] Monitoring and teardown guide
