# VPC Module

Cross-region VPC module for HA AWS infrastructure.

## Inputs
| Name | Type | Description |
|------|------|-------------|
| vpc_cidr | string | CIDR block for VPC |
| environment | string | Environment name |
| region | string | AWS region |

## Outputs
| Name | Description |
|------|-------------|
| vpc_id | VPC ID |
| public_subnet_ids | Public subnet IDs |
| private_subnet_ids | Private subnet IDs |
