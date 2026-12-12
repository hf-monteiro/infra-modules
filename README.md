# Reusable Infrastructure Modules

[![CI](https://github.com/hf-monteiro/infra-modules/actions/workflows/ci.yml/badge.svg)](https://github.com/hf-monteiro/infra-modules/actions/workflows/ci.yml)

A collection of reusable Terraform modules for common AWS services. Each module is independently consumable and designed to be composed into larger environment configurations.

## Architecture

```mermaid
flowchart LR
    subgraph Networking
        VPC["exp-vpc\nVPC + public/private subnets\n+ IGW + NAT gateway"]
    end

    subgraph Compute
        EKS["exp-eks\nEKS Cluster\n+ Node Group\n+ OIDC + IAM Roles"]
    end

    subgraph Database
        PG["exp-rds-postgres\nAurora PostgreSQL"]
        MY["exp-rds-mysql\nAurora MySQL"]
        DOCDB["exp-doc-db\nDocumentDB Cluster"]
    end

    subgraph Storage
        S3P["exp-s3-private\nPrivate S3 Bucket"]
        S3W["exp-s3-website\nS3 Static Website\n+ CORS"]
    end

    subgraph Messaging
        SQS["exp-high-perf-fifo-queue\nSQS FIFO Queue"]
    end

    subgraph Directory
        DIR["exp-simple-directory\nAWS Directory Service"]
    end

    VPC --> EKS
    VPC --> PG
    VPC --> MY
    VPC --> DOCDB
    VPC --> DIR
```

## Available Modules

| Module | Description |
|--------|-------------|
| `exp-vpc` | VPC with public and private subnets per AZ, Internet Gateway, NAT gateway, and route tables; optional EKS subnet tags |
| `exp-eks` | EKS cluster with managed node group, OIDC provider, and IAM roles |
| `exp-rds-postgres` | Aurora PostgreSQL cluster and instance in an existing subnet group; master password managed by AWS |
| `exp-rds-mysql` | Aurora MySQL cluster and instance in an existing subnet group; master password managed by AWS |
| `exp-doc-db` | DocumentDB cluster and instance in an existing subnet group; master password managed by AWS |
| `exp-s3-private` | S3 bucket with a private ACL |
| `exp-s3-website` | S3 bucket configured for static website hosting, with CORS and public-read ACL |
| `exp-high-perf-fifo-queue` | SQS FIFO queue |
| `exp-simple-directory` | AWS Directory Service directory (Simple AD by default) |

Every module requires an `env` input, which is used for naming and tagging. See each module's `vars.tf` for the full list of inputs.

## Usage

Reference a module from your Terraform configuration using the Git source:

```hcl
module "vpc" {
  source   = "git::https://github.com/hf-monteiro/infra-modules.git//exp-vpc?ref=v1.0.0"
  env      = var.env
  vpc-cidr = var.cidr
  vpc-name = var.vpc-name
}

module "eks" {
  source             = "git::https://github.com/hf-monteiro/infra-modules.git//exp-eks?ref=v1.0.0"
  env                = var.env
  cluster_name       = var.cluster_name
  cluster_subnet_ids = [for s in module.vpc.private-subnets : s.id]
  worker_subnet_ids  = [for s in module.vpc.private-subnets : s.id]
}
```

The `?ref=` value pins a release tag; see the repository's tags for available versions. [`aws-tf-simple-eks`](https://github.com/hf-monteiro/aws-tf-simple-eks) consumes these modules this way.

After referencing a module or upgrading its version, reinitialize Terraform:

```shell
terraform init
terraform plan
terraform apply
```

## License

Released under the [MIT License](LICENSE).
