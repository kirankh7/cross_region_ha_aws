# cross_region_ha_aws

Cross-region high-availability infrastructure on AWS using Terraform.

## Architecture

```
Primary Region (us-east-1)        Secondary Region (us-west-2 / eu-west-1)
┌─────────────────────────┐       ┌─────────────────────────┐
│  ALB → EC2 (Multi-AZ)  │──────▶│  ALB → EC2 (Multi-AZ)  │
│  RDS Primary            │──────▶│  RDS Read Replica        │
│  S3 (primary)           │──────▶│  S3 (replicated)         │
└─────────────────────────┘       └─────────────────────────┘
```

## Deploy

```bash
# Plan first (always)
./scripts/deploy.sh dev plan
./scripts/deploy.sh dev apply

# Production
./scripts/deploy.sh prod plan
./scripts/deploy.sh prod apply
```

## Environment Isolation

- Dev and prod have separate SSH keys (never shared)
- Separate Terraform state per environment
- `--auto-approve` is NEVER used — every apply requires a reviewed plan

## Remote State Setup

1. Create an S3 bucket and DynamoDB table for state locking
2. Uncomment the `backend "s3"` block in each environment's `backend.tf`
3. Run `terraform init` to migrate state

## AI Opportunities

- **Cost anomaly detection**: Use Claude to analyze AWS Cost Explorer data and flag unexpected spend
- **Infra Q&A**: Natural language queries like "how many instances are running in us-east-1?"
- **Incident correlation**: Cross-reference CloudWatch alarms with deployment history
