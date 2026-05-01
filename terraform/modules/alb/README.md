# ALB Module

Application Load Balancer module with cross-region failover.

## Inputs
| Name | Type | Description |
|------|------|-------------|
| vpc_id | string | VPC ID |
| subnets | list | Subnet IDs |
| environment | string | Environment name |

## Outputs
| Name | Description |
|------|-------------|
| alb_dns | ALB DNS name |
| target_group_arn | Target group ARN |
