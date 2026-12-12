# Private Bucket

This Terraform module creates an S3 bucket named `<bucket-name>-<env>` with a private ACL.

## Variables

- **bucket-name**: Mandatory. Specifies the unique name for the S3 bucket.
- **env**: Mandatory. Indicates the deployment environment (e.g., prod, dev) for the bucket.

## Outputs

- **bucket-arn**: Outputs the Amazon Resource Name (ARN) of the newly created S3 bucket.
