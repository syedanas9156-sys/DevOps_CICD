# AWS Real-Time Data Backup and Disaster Recovery

Terraform provisions a private S3 backup bucket with versioning, server-side encryption, public-access blocking and noncurrent-version retention. The repository includes configurable infrastructure and outputs.

## Requirements
- Terraform >= 1.5
- AWS CLI configured with a least-privilege IAM identity

## Deploy
```bash
cd terraform
terraform init
terraform plan -var="bucket_name=YOUR-GLOBALLY-UNIQUE-BUCKET-NAME"
terraform apply -var="bucket_name=YOUR-GLOBALLY-UNIQUE-BUCKET-NAME"
```

This provisions billable AWS resources. Review the plan and pricing first. Run `terraform destroy -var="bucket_name=YOUR-GLOBALLY-UNIQUE-BUCKET-NAME"` when finished. The bucket is configured with `force_destroy = false`; remove stored objects and versions before destruction.

## Recovery workflow
Upload a test file, upload a changed version under the same key, then restore the earlier version using the S3 console or `aws s3api get-object` with the chosen `version-id`. Verify the restored file checksum before using it.

No cloud deployment is claimed by this repository until you apply and validate it in your own AWS account. Never commit credentials or customer data.
