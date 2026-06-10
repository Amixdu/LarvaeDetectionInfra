# LarvaeDetection Infrastructure

Terraform configuration for the AWS infrastructure backing the Larvae Detection system. Currently provisions the S3 bucket used for video storage.

## Structure

```
envs/
  dev/
    main.tf                    # Calls modules for the dev environment
    providers.tf               # AWS provider + credentials
    variables.tf               # Input variables with dev defaults
    terraform.tfvars.example   # Copy to terraform.tfvars and fill in secrets
modules/
  s3/
    main.tf                    # S3 bucket + public access block + CORS rules
    variables.tf
    outputs.tf
```

## What gets created

**S3 Bucket** (`larvae-media-dev` by default):
- All public access blocked
- CORS configured for direct browser/mobile PUT/POST uploads
- Used by the mobile app for presigned video uploads and by the backend for video retrieval

## Usage

### Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) >= 1.0
- AWS credentials with S3 permissions

### Deploy

```bash
cd envs/dev

# First time only
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and set your aws_access_key, aws_secret_key, and bucket_name

terraform init
terraform plan
terraform apply
```

### Tear down

```bash
terraform destroy
```

## Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `bucket_name` | `larvae-media-dev` | S3 bucket name |
| `aws_access_key` | — | AWS access key (sensitive) |
| `aws_secret_key` | — | AWS secret key (sensitive) |
| `aws_region` | `us-east-1` | AWS region |

## Adding environments

To add a `prod` environment, copy `envs/dev/` to `envs/prod/` and update the variable defaults (e.g. `bucket_name = "larvae-media-prod"`).
